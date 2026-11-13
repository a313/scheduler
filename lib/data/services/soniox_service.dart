import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../domain/entities/soniox_token.dart';
import '../../domain/entities/translate_language.dart';

/// Audio format streamed to Soniox. Must match the recorder config.
const sonioxSampleRate = 16000;
const sonioxNumChannels = 1;

/// One real-time session: transcription only, one-way or two-way
/// translation, depending on [config].
///
/// Docs: https://docs.soniox.com/stt/api-reference/websocket-api
class SonioxSession {
  static const _url = 'wss://stt-rt.soniox.com/transcribe-websocket';
  static const model = 'stt-rt-v6';

  final String apiKey;
  final TranslateConfig config;
  final void Function(List<SonioxToken> tokens) onTokens;
  final void Function(String message) onError;

  /// Called when the server closes the connection.
  final void Function()? onClosed;

  SonioxSession({
    required this.apiKey,
    required this.config,
    required this.onTokens,
    required this.onError,
    this.onClosed,
  });

  WebSocketChannel? _channel;
  StreamSubscription? _sub;
  Completer<void>? _finished;
  bool _closing = false;

  bool get isOpen => _channel != null && !_closing;

  Future<void> connect() async {
    final channel = IOWebSocketChannel.connect(
      Uri.parse(_url),
      headers: {'Authorization': 'Bearer $apiKey'},
      connectTimeout: const Duration(seconds: 10),
    );
    await channel.ready;
    _channel = channel;
    _finished = Completer<void>();

    _sub = channel.stream.listen(
      _onMessage,
      onError: (Object e) {
        if (!_closing) onError(e.toString());
        _complete();
      },
      onDone: () {
        _complete();
        if (!_closing) onClosed?.call();
      },
    );

    final translation = config.translationJson;
    final request = {
      'model': model,
      'audio_format': 'pcm_s16le',
      'sample_rate': sonioxSampleRate,
      'num_channels': sonioxNumChannels,
      if (config.hints.isNotEmpty) 'language_hints': config.hints,
      'enable_language_identification': true,
      'enable_speaker_diarization': true,
      'enable_endpoint_detection': true,
      if (translation != null) 'translation': translation,
    };
    _log('config ${jsonEncode(request)}');
    channel.sink.add(jsonEncode(request));
  }

  /// ~120 ms of audio per frame, like the Soniox examples. The recorder
  /// emits ~20 ms chunks; sending each as its own frame is wasteful.
  static const _chunkBytes =
      sonioxSampleRate * sonioxNumChannels * 2 * 120 ~/ 1000;

  final _pending = BytesBuilder(copy: false);

  /// Audio sent so far, in ms (debug: compared with `total_audio_proc_ms`).
  int _sentBytes = 0;
  int get _sentMs =>
      _sentBytes * 1000 ~/ (sonioxSampleRate * sonioxNumChannels * 2);

  void sendAudio(Uint8List bytes) {
    if (!isOpen) return;
    _pending.add(bytes);
    if (_pending.length >= _chunkBytes) _flushAudio();
  }

  void _flushAudio() {
    if (_pending.isEmpty || _channel == null) return;
    final chunk = _pending.takeBytes();
    _sentBytes += chunk.length;
    _channel!.sink.add(chunk);
  }

  /// Gracefully ends the stream: the server flushes remaining tokens, sends
  /// `finished: true`, then closes the connection.
  Future<void> finish({Duration timeout = const Duration(seconds: 5)}) async {
    final channel = _channel;
    if (channel == null || _closing) return;
    try {
      _flushAudio();
      // An empty text frame ends the stream.
      channel.sink.add('');
      await _finished?.future.timeout(timeout);
    } catch (_) {
      // Timed out: close anyway.
    }
    await close();
  }

  Future<void> close() async {
    _closing = true;
    await _sub?.cancel();
    _sub = null;
    await _channel?.sink.close();
    _channel = null;
    _complete();
  }

  void _complete() {
    if (_finished != null && !_finished!.isCompleted) _finished!.complete();
  }

  /// Debug builds only. `developer.log` is not truncated like `debugPrint`,
  /// so long responses show in full in the Debug Console.
  static void _log(String message) {
    if (kDebugMode) developer.log(message, name: 'Soniox');
  }

  void _onMessage(dynamic message) {
    if (message is! String) return;
    if (kDebugMode) {
      // lag = audio sent - audio the server has processed. It must stay
      // small (< ~1 s); growing means audio reaches the server too slowly.
      final m = RegExp(r'"total_audio_proc_ms":(\d+)').firstMatch(message);
      final proc = m == null ? null : int.parse(m.group(1)!);
      _log(
        proc == null
            ? message
            : 'sent=${_sentMs}ms lag=${_sentMs - proc}ms $message',
      );
    }
    final Map<String, dynamic> json;
    try {
      json = jsonDecode(message) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('Soniox: invalid message $message');
      return;
    }

    if (json['error_code'] != null || json['error_message'] != null) {
      onError(
        '${json['error_code'] ?? ''} ${json['error_message'] ?? ''}'.trim(),
      );
      return;
    }

    final tokens =
        (json['tokens'] as List? ?? const [])
            .map((e) => SonioxToken.fromJson(e as Map<String, dynamic>))
            .toList();
    if (tokens.isNotEmpty) onTokens(tokens);

    if (json['finished'] == true) _complete();
  }
}
