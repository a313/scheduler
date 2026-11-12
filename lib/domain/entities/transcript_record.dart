import 'transcript_bubble.dart';

/// One sentence of a saved transcript.
class TranscriptLine {
  final String? speaker;
  final String? language;
  final String original;
  final String translation;

  const TranscriptLine({
    this.speaker,
    this.language,
    required this.original,
    this.translation = '',
  });

  factory TranscriptLine.fromBubble(TranscriptBubble b) => TranscriptLine(
    speaker: b.speaker,
    language: b.language,
    original: b.originalText,
    translation: b.translationText,
  );

  /// Read-only bubble, so saved lines reuse the meeting bubble widget.
  TranscriptBubble toBubble(int id) => TranscriptBubble(
    id: id,
    speaker: speaker,
    language: language,
    original: original,
    translation: translation,
    closed: true,
    needsTranslation: translation.isNotEmpty,
  );
}

/// A saved live translation session.
///
/// [lines] is only filled when saving; the list screen reads the header only
/// and the detail screen loads lines with `TranscriptRepo.getLines`.
class TranscriptRecord {
  /// `null` until saved.
  final int? id;
  final String name;
  final DateTime createdAt;

  /// Total recording time.
  final Duration duration;
  final String languageA;
  final String languageB;
  final List<TranscriptLine> lines;

  const TranscriptRecord({
    this.id,
    required this.name,
    required this.createdAt,
    required this.duration,
    required this.languageA,
    required this.languageB,
    this.lines = const [],
  });
}
