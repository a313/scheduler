import 'dart:async';
import 'dart:developer' as developer;
import 'dart:math' as math;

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

import '../components/save_transcript_bottomsheet.dart';

enum MeetingStatus { idle, connecting, recording, stopping }

class MeetingController extends BaseController {
  late final TranslateConfig config;

  TranslateMode get mode => config.mode;

  /// Chosen languages, in the order they were picked.
  late final List<TranslateLanguage> languages =
      config.languages.map(TranslateLanguage.of).toList();

  /// GetBuilder id of the finished bubbles list.
  static const finishedId = 'finished';

  /// GetBuilder id of the bubbles still being spoken / translated.
  static const activeId = 'active';

  final _assembler = TranscriptAssembler();
  List<TranscriptBubble> get bubbles => _assembler.bubbles;

  /// Bubbles whose translation is done. Only grows while recording, so the
  /// list view is rebuilt only when a bubble is added.
  List<TranscriptBubble> finishedBubbles = const [];

  /// Bubbles still being spoken or translated, shown below the list.
  List<TranscriptBubble> activeBubbles = const [];

  bool get isTranscriptEmpty =>
      finishedBubbles.isEmpty && activeBubbles.isEmpty;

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
    config =
        args is TranslateConfig
            ? args
            : TranslateConfig(
              TranslateMode.oneWay,
              local.getTranslateLanguages().take(3).toList(),
            );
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
    // Without an input device (e.g. a simulator on a Mac without mic), iOS
    // throws a native exception in startStream that crashes the app.
    if (!await _hasInputDevice(recorder)) {
      await recorder.dispose();
      showSnackBar('No microphone found'.tr);
      return;
    }
    _recorder = recorder;

    _setStatus(MeetingStatus.connecting);
    // Rule 3: keep the screen on while recording.
    await WakelockPlus.enable();

    try {
      final session = SonioxSession(
        apiKey: Env.sonioxApiKey,
        config: config,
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
      _audioSub = stream.listen((bytes) {
        if (kDebugMode) _logAudioLevel(bytes);
        session.sendAudio(bytes);
      });
      _startedAt ??= DateTime.now();
      _recordingSince = DateTime.now();
      _setStatus(MeetingStatus.recording);
    } catch (e) {
      debugPrint('Live translate start failed: $e');
      await _release();
      showSnackBar('Cannot connect to translation service'.tr);
    }
  }

  int _levelBytes = 0;
  double _levelSquares = 0;
  int _levelPeak = 0;
  final _levelClock = Stopwatch();

  /// Debug: logs the RMS / peak of the PCM16 audio about once a second, to
  /// tell silence (no mic) from real speech. Speech is usually RMS > 300.
  /// `wall` is the real time it took to receive 1 s of audio: it must be
  /// ~1000 ms, much less means the recorder sends more audio than real time.
  void _logAudioLevel(Uint8List bytes) {
    if (!_levelClock.isRunning) _levelClock.start();
    final data = ByteData.sublistView(bytes);
    for (var i = 0; i + 1 < bytes.length; i += 2) {
      final v = data.getInt16(i, Endian.little);
      _levelSquares += v * v;
      _levelPeak = math.max(_levelPeak, v.abs());
    }
    _levelBytes += bytes.length;
    if (_levelBytes < sonioxSampleRate * 2) return;
    final rms = math.sqrt(_levelSquares / (_levelBytes / 2));
    final audioMs = _levelBytes * 1000 ~/ (sonioxSampleRate * 2);
    developer.log(
      'audio ${audioMs}ms in wall ${_levelClock.elapsedMilliseconds}ms '
      'rms=${rms.round()} peak=$_levelPeak',
      name: 'Mic',
    );
    _levelClock.reset();
    _levelBytes = 0;
    _levelSquares = 0;
    _levelPeak = 0;
  }

  Future<bool> _hasInputDevice(AudioRecorder recorder) async {
    try {
      return (await recorder.listInputDevices()).isNotEmpty;
    } catch (e) {
      // Cannot tell: let startStream try.
      debugPrint('List input devices failed: $e');
      return true;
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
    _splitBubbles();
    _refreshAll();
  }

  /// Back button / swipe back. Returns whether the page may close.
  Future<bool> onWillLeave() async {
    if (status == MeetingStatus.stopping) return false;
    if (isRecording) await stop();
    return _confirmEnd();
  }

  /// Asks to name and save the transcript. Returns `false` when the sheet
  /// was dismissed, so the meeting goes on. Save / Don't save both leave.
  Future<bool> _confirmEnd() async {
    if (!hasTranscript) return true;
    if (_prompting) return false;
    _prompting = true;
    try {
      final startedAt = _startedAt ?? DateTime.now();
      final result = await bottomSheet<SaveTranscriptResult>(
        SaveTranscriptBottomSheet(
          defaultName:
              '${'Meeting'.tr} ${DateFormat('dd/MM HH:mm').format(startedAt)}',
        ),
      );
      if (result == null) return false;
      if (result.shouldSave) await _save(result.name!, startedAt);
      return true;
    } finally {
      _prompting = false;
    }
  }

  Future<void> _save(String name, DateTime startedAt) async {
    final record = TranscriptRecord(
      name: name,
      createdAt: startedAt,
      duration: recordedDuration,
      config: config,
      lines:
          bubbles
              .where((b) => b.originalText.isNotEmpty)
              .map(TranscriptLine.fromBubble)
              .toList(),
    );
    try {
      await Get.find<TranscriptRepo>().save(record);
      showSnackBar('Transcript saved'.tr, type: SnackBarType.success);
    } catch (e) {
      debugPrint('Save transcript failed: $e');
      showSnackBar('Cannot save transcript'.tr);
    }
  }

  void _onTokens(List<SonioxToken> tokens) {
    _assembler.process(tokens);
    final wasEmpty = isTranscriptEmpty;
    final finishedChanged = _splitBubbles();
    // The empty hint lives in the list area, so it depends on both lists.
    if (finishedChanged || wasEmpty != isTranscriptEmpty) update([finishedId]);
    update([activeId]);
  }

  /// Splits [bubbles] into [finishedBubbles] and [activeBubbles]. Returns
  /// whether [finishedBubbles] changed.
  bool _splitBubbles() {
    final all = bubbles;
    final n = _assembler.finishedCount;
    activeBubbles = all.sublist(n);
    if (n == finishedBubbles.length) return false;
    finishedBubbles = all.sublist(0, n);
    return true;
  }

  void _refreshAll() {
    if (isClosed) return;
    update();
    update([finishedId, activeId]);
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
    _splitBubbles();
    if (!isClosed) _setStatus(MeetingStatus.idle);
  }

  void _setStatus(MeetingStatus value) {
    status = value;
    _refreshAll();
  }
}
