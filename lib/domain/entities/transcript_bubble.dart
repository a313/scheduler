/// One chat box in the meeting screen: a single sentence from one speaker,
/// with its translation.
class TranscriptBubble {
  final int id;
  final String? speaker;
  String? language;

  /// Finalized spoken text.
  String original;

  /// Non-final spoken text (may still change).
  String originalPending;

  /// Finalized translated text.
  String translation;

  /// Non-final translated text (may still change).
  String translationPending;

  /// No more spoken tokens will be added to this bubble.
  bool closed;

  /// The sentence ended with ASCII punctuation (`.`, `?`, `!`). The bubble is
  /// closed once the next token confirms a new sentence started, so that
  /// numbers like `3.5` are not split.
  bool softEnded;

  /// At least one spoken token is going to be translated.
  bool needsTranslation;

  TranscriptBubble({
    required this.id,
    this.speaker,
    this.language,
    this.original = '',
    this.originalPending = '',
    this.translation = '',
    this.translationPending = '',
    this.closed = false,
    this.softEnded = false,
    this.needsTranslation = false,
  });

  String get originalText => (original + originalPending).trim();

  String get translationText => (translation + translationPending).trim();

  bool get hasPending =>
      originalPending.isNotEmpty || translationPending.isNotEmpty;

  TranscriptBubble copy() => TranscriptBubble(
        id: id,
        speaker: speaker,
        language: language,
        original: original,
        originalPending: originalPending,
        translation: translation,
        translationPending: translationPending,
        closed: closed,
        softEnded: softEnded,
        needsTranslation: needsTranslation,
      );
}
