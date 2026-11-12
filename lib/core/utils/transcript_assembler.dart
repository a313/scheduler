import 'dart:math';

import '../../domain/entities/soniox_token.dart';
import '../../domain/entities/transcript_bubble.dart';

/// Turns the Soniox token stream into chat bubbles, one sentence per bubble.
///
/// A bubble is closed when:
/// 1. an `<end>` token arrives (endpoint detection),
/// 2. the sentence ends (`.`, `?`, `!`, `。`, ...),
/// 3. the speaker changes (or the spoken language changes).
///
/// Translation tokens arrive after the spoken tokens they translate, so they
/// are attached to the oldest bubble whose translation is not complete yet.
///
/// Final tokens are applied to the persistent state. Non-final tokens are
/// replaced on every response, so they are applied to a copy used only for
/// display.
class TranscriptAssembler {
  final List<TranscriptBubble> _bubbles = [];
  int _translationIdx = 0;
  int _nextId = 0;
  List<TranscriptBubble> _display = const [];

  /// Bubbles to render, including non-final text.
  List<TranscriptBubble> get bubbles => _display;

  bool get isEmpty => _display.isEmpty;

  static const _hardTerminators = {'。', '？', '！', '…', '؟', '।'};
  static const _softTerminators = {'.', '?', '!'};

  void process(List<SonioxToken> tokens) {
    final ctx = _Context(_bubbles, _translationIdx, _nextId, pending: false);
    for (final t in tokens.where((t) => t.isFinal)) {
      _apply(ctx, t);
    }
    _translationIdx = ctx.translationIdx;
    _nextId = ctx.nextId;

    final pending = tokens.where((t) => !t.isFinal).toList();
    if (pending.isEmpty) {
      _display = List.of(_bubbles);
      return;
    }

    // Only bubbles from here on can be touched by non-final tokens.
    final lastOpen = _bubbles.isNotEmpty && !_bubbles.last.closed
        ? _bubbles.length - 1
        : _bubbles.length;
    final start = min(_translationIdx, lastOpen);
    final preview = [
      ..._bubbles.sublist(0, start),
      ..._bubbles.sublist(start).map((b) => b.copy()),
    ];
    final previewCtx =
        _Context(preview, _translationIdx, _nextId, pending: true);
    for (final t in pending) {
      _apply(previewCtx, t);
    }
    _display = preview;
  }

  /// Call when the stream stops. The next session starts in a new bubble and
  /// its translations never attach to bubbles of this session.
  void closeSession() {
    for (final b in _bubbles) {
      b.closed = true;
    }
    _translationIdx = _bubbles.length;
    _display = List.of(_bubbles);
  }

  void clear() {
    _bubbles.clear();
    _translationIdx = 0;
    _display = const [];
  }

  void _apply(_Context ctx, SonioxToken t) {
    if (t.isFin) return;
    if (t.isEnd) {
      // Rule 5.1: endpoint detected.
      ctx.open?.closed = true;
      return;
    }
    if (t.isTranslation) {
      _applyTranslation(ctx, t);
    } else {
      _applyOriginal(ctx, t);
    }
  }

  void _applyOriginal(_Context ctx, SonioxToken t) {
    var open = ctx.open;
    if (open != null) {
      final speakerChanged = t.speaker != null &&
          open.speaker != null &&
          t.speaker != open.speaker;
      final languageChanged = t.language != null &&
          open.language != null &&
          t.language != open.language;
      final newSentence = open.softEnded && t.text.startsWith(' ');
      // Rule 5.3 (speaker), 5.2 (sentence end confirmed).
      if (speakerChanged || languageChanged || newSentence) {
        open.closed = true;
        open = null;
      } else {
        open.softEnded = false;
      }
    }

    if (open == null) {
      if (t.text.trim().isEmpty) return;
      open = TranscriptBubble(
        id: ctx.nextId++,
        speaker: t.speaker,
        language: t.language,
      );
      ctx.list.add(open);
    }

    open.language ??= t.language;
    if (ctx.pending) {
      open.originalPending += t.text;
    } else {
      open.original += t.text;
    }
    if (t.isOriginal) open.needsTranslation = true;

    // Rule 5.2: end of sentence.
    final last = _lastChar(t.text);
    if (_hardTerminators.contains(last)) {
      open.closed = true;
    } else if (_softTerminators.contains(last)) {
      open.softEnded = true;
    }
  }

  void _applyTranslation(_Context ctx, SonioxToken t) {
    final list = ctx.list;
    var idx = ctx.translationIdx;
    if (idx >= list.length) return;

    void skipUntranslated() {
      while (idx < list.length - 1 &&
          list[idx].closed &&
          !list[idx].needsTranslation) {
        idx++;
      }
    }

    skipUntranslated();

    // The current target is done: closed and its translation ended a sentence.
    final current = list[idx];
    if (current.closed &&
        current.translation.isNotEmpty &&
        _isTerminator(_lastChar(current.translation)) &&
        idx < list.length - 1) {
      idx++;
      skipUntranslated();
    }

    // The translated text belongs to another speaker / language: jump ahead.
    bool matches(TranscriptBubble b) =>
        (t.speaker == null || b.speaker == null || b.speaker == t.speaker) &&
        (t.sourceLanguage == null ||
            b.language == null ||
            b.language == t.sourceLanguage);
    if (list[idx].closed && !matches(list[idx])) {
      for (var j = idx + 1; j < list.length; j++) {
        if (matches(list[j])) {
          idx = j;
          break;
        }
      }
    }

    final target = list[idx];
    if (ctx.pending) {
      target.translationPending += t.text;
    } else {
      target.translation += t.text;
    }
    ctx.translationIdx = idx;
  }

  static bool _isTerminator(String c) =>
      _hardTerminators.contains(c) || _softTerminators.contains(c);

  static String _lastChar(String text) {
    final trimmed = text.trimRight();
    if (trimmed.isEmpty) return '';
    return trimmed.substring(trimmed.length - 1);
  }
}

class _Context {
  final List<TranscriptBubble> list;
  int translationIdx;
  int nextId;
  final bool pending;

  _Context(this.list, this.translationIdx, this.nextId,
      {required this.pending});

  TranscriptBubble? get open =>
      list.isNotEmpty && !list.last.closed ? list.last : null;
}
