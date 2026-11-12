import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../domain/entities/soniox_token.dart';

/// Audio format streamed to Soniox. Must match the recorder config.
const sonioxSampleRate = 16000;
const sonioxNumChannels = 1;

/// One real-time transcription + two-way translation session.
///
/// Docs: https://docs.soniox.com/stt/api-reference/websocket-api
class SonioxSession {
  static const _url = 'wss://stt-rt.soniox.com/transcribe-websocket';
  static const model = 'stt-rt-v6';

  final String apiKey;
  final String languageA;
  final String languageB;
  final void Function(List<SonioxToken> tokens) onTokens;
  final void Function(String message) onError;

  /// Called when the server closes the connection.
  final void Function()? onClosed;

  SonioxSession({
    required this.apiKey,
    required this.languageA,
    required this.languageB,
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

    channel.sink.add(jsonEncode({
      'model': model,
      'audio_format': 'pcm_s16le',
      'sample_rate': sonioxSampleRate,
      'num_channels': sonioxNumChannels,
      'language_hints': [languageA, languageB],
      'enable_language_identification': true,
      'enable_speaker_diarization': true,
      'enable_endpoint_detection': true,
      'translation': {
        'type': 'two_way',
        'language_a': languageA,
        'language_b': languageB,
      },
    }));
  }

  void sendAudio(Uint8List bytes) {
    if (!isOpen) return;
    _channel!.sink.add(bytes);
  }

  /// Gracefully ends the stream: the server flushes remaining tokens, sends
  /// `finished: true`, then closes the connection.
  Future<void> finish({Duration timeout = const Duration(seconds: 5)}) async {
    final channel = _channel;
    if (channel == null || _closing) return;
    try {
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

  void _onMessage(dynamic message) {
    if (message is! String) return;
    final Map<String, dynamic> json;
    try {
      json = jsonDecode(message) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('Soniox: invalid message $message');
      return;
    }

    if (json['error_code'] != null || json['error_message'] != null) {
      onError('${json['error_code'] ?? ''} ${json['error_message'] ?? ''}'
          .trim());
      return;
    }

    final tokens = (json['tokens'] as List? ?? const [])
        .map((e) => SonioxToken.fromJson(e as Map<String, dynamic>))
        .toList();
    if (tokens.isNotEmpty) onTokens(tokens);

    if (json['finished'] == true) _complete();
  }
}
