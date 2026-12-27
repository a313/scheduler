/// Order in which the cards of a set are shown.
enum FlashcardOrder { random, sequential }

class FlashcardCategory {
  const FlashcardCategory({
    required this.id,
    required this.name,
    required this.total,
    required this.remaining,
  });

  final int id;
  final String name;

  /// Number of cards in the set.
  final int total;

  /// Cards not yet marked as remembered.
  final int remaining;
}

/// A card read from a file, not stored yet.
class FlashcardDraft {
  const FlashcardDraft({
    required this.title,
    required this.explain,
    this.number,
  });

  /// Identifies the card within its file. Null when the file repeats it.
  final int? number;
  final String title;
  final String explain;
}

class Flashcard {
  const Flashcard({
    required this.id,
    required this.title,
    required this.explain,
  });

  final int id;

  /// May contain `*highlighted*` text, as does [explain].
  final String title;
  final String explain;
}
