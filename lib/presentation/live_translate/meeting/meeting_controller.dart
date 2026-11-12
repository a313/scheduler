import 'dart:async';

import 'package:aio/core/env.dart';
import 'package:aio/core/utils/constants/enums.dart';
import 'package:aio/core/state_management/base_controller.dart';
import 'package:aio/core/utils/transcript_assembler.dart';
import 'package:aio/data/services/soniox_service.dart';
import 'package:aio/domain/entities/soniox_token.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:aio/domain/entities/transcript_bubble.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/domain/repo_abs/transcript_repo_abs.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:record/record.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../components/save_transcript_popup.dart';

enum MeetingStatus { idle, connecting, recording, stopping }

class MeetingController extends BaseController {
  late final TranslateLanguage languageA;
  late final TranslateLanguage languageB;

  final _assembler = TranscriptAssembler();
  List<TranscriptBubble> get bubbles => _assembler.bubbles;

  MeetingStatus status = MeetingStatus.idle;
  bool get isRecording => status == MeetingStatus.recording;
  bool get isBusy =>
      status == MeetingStatus.connecting || status == MeetingStatus.stopping;

  AudioRecorder? _recorder;
  StreamSubscription<Uint8List>? _audioSub;
  SonioxSession? _session;

  /// When the first recording of this meeting started.
  DateTime? _startedAt;

  /// Start of the current recording, `null` when not recording.
  DateTime? _recordingSince;

  /// Recording time of the finished recordings.
  Duration _recorded = Duration.zero;

  Duration get recordedDuration =>
      _recorded +
      (_recordingSince == null
          ? Duration.zero
          : DateTime.now().difference(_recordingSince!));

  bool get hasTranscript => bubbles.any((b) => b.originalText.isNotEmpty);

  bool _prompting = false;

  @override
  void onInit() {
    final args = Get.arguments;
    if (args is List && args.length == 2) {
      languageA = args[0] as TranslateLanguage;
      languageB = args[1] as TranslateLanguage;
    } else {
      final codes = local.getTranslateLanguages();
      languageA = TranslateLanguage.of(codes[0]);
      languageB = TranslateLanguage.of(codes[1]);
    }
    super.onInit();
  }

  @override
  void onClose() {
    _release();
    super.onClose();
  }

  Future<void> onToggleRecord() async {
    if (isBusy) return;
    if (isRecording) {
      await stop();
      // Stopping ends the meeting: ask to save, then leave.
      if (await _confirmEnd()) Get.back();
    } else {
      await start();
    }
  }

  Future<void> start() async {
    if (!Env.hasSonioxKey) {
      showSnackBar('Missing SONIOX_API_KEY. Build with --dart-define.'.tr);
      return;
    }

    final recorder = AudioRecorder();
    if (!await recorder.hasPermission()) {
      await recorder.dispose();
      showSnackBar('Microphone permission is required'.tr);
      return;
    }
    _recorder = recorder;

    _setStatus(MeetingStatus.connecting);
    // Rule 3: keep the screen on while recording.
    await WakelockPlus.enable();

    try {
      final session = SonioxSession(
        apiKey: Env.sonioxApiKey,
        languageA: languageA.code,
        languageB: languageB.code,
        onTokens: _onTokens,
        onError: _onSessionError,
        onClosed: _onSessionClosed,
      );
      _session = session;
      await session.connect();

      final stream = await recorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: sonioxSampleRate,
          numChannels: sonioxNumChannels,
          echoCancel: true,
          noiseSuppress: true,
        ),
      );
      // The page was closed (or the session failed) while connecting.
      if (isClosed || _session != session) {
        try {
          await recorder.stop();
        } catch (_) {}
        await session.close();
        return;
      }
      _audioSub = stream.listen(session.sendAudio);
      _startedAt ??= DateTime.now();
      _recordingSince = DateTime.now();
      _setStatus(MeetingStatus.recording);
    } catch (e) {
      debugPrint('Live translate start failed: $e');
      await _release();
      showSnackBar('Cannot connect to translation service'.tr);
    }
  }

  Future<void> stop() async {
    if (status != MeetingStatus.recording) return;
    _setStatus(MeetingStatus.stopping);
    await _audioSub?.cancel();
    _audioSub = null;
    await _recorder?.stop();
    // Flush the remaining tokens before closing.
    await _session?.finish();
    await _release();
  }

  void clearTranscript() {
    _assembler.clear();
    _startedAt = null;
    _recorded = Duration.zero;
    update();
  }

  /// Back button / swipe back. Returns whether the page may close.
  Future<bool> onWillLeave() async {
    if (status == MeetingStatus.stopping) return false;
    if (isRecording) await stop();
    return _confirmEnd();
  }

  /// Asks to name and save the transcript. Returns `false` when the dialog
  /// was dismissed, so the meeting goes on.
  Future<bool> _confirmEnd() async {
    if (!hasTranscript) return true;
    if (_prompting) return false;
    _prompting = true;
    try {
      final startedAt = _startedAt ?? DateTime.now();
      final result = await showPopup<SaveTranscriptResult>(
        SaveTranscriptPopup(
          defaultName:
              '${'Meeting'.tr} ${DateFormat('dd/MM HH:mm').format(startedAt)}',
        ),
      );
      if (result == null) return false;
      if (result.shouldSave) {
        return await _save(result.name!, startedAt);
      }
      return true;
    } finally {
      _prompting = false;
    }
  }

  Future<bool> _save(String name, DateTime startedAt) async {
    final record = TranscriptRecord(
      name: name,
      createdAt: startedAt,
      duration: recordedDuration,
      languageA: languageA.code,
      languageB: languageB.code,
      lines:
          bubbles
              .where((b) => b.originalText.isNotEmpty)
              .map(TranscriptLine.fromBubble)
              .toList(),
    );
    try {
      await Get.find<TranscriptRepo>().save(record);
      showSnackBar('Transcript saved'.tr, type: SnackBarType.success);
      return true;
    } catch (e) {
      debugPrint('Save transcript failed: $e');
      showSnackBar('Cannot save transcript'.tr);
      return false;
    }
  }

  void _onTokens(List<SonioxToken> tokens) {
    _assembler.process(tokens);
    update();
  }

  void _onSessionError(String message) {
    showSnackBar(message);
    _release();
  }

  void _onSessionClosed() {
    // The server closed the connection while we were still streaming.
    if (status == MeetingStatus.recording) _release();
  }

  Future<void> _release() async {
    final audioSub = _audioSub;
    final recorder = _recorder;
    final session = _session;
    _audioSub = null;
    _recorder = null;
    _session = null;

    final since = _recordingSince;
    _recordingSince = null;
    if (since != null) _recorded += DateTime.now().difference(since);

    await audioSub?.cancel();
    if (recorder != null) {
      try {
        await recorder.stop();
      } catch (_) {}
      await recorder.dispose();
    }
    await session?.close();
    await WakelockPlus.disable();

    _assembler.closeSession();
    if (!isClosed) _setStatus(MeetingStatus.idle);
  }

  void _setStatus(MeetingStatus value) {
    status = value;
    if (!isClosed) update();
  }
}
