import '../entities/flashcard.dart';

abstract class FlashcardRepo {
  /// All categories with their card counts. Emits again when data changes.
  Stream<List<FlashcardCategory>> watchCategories();

  /// Cards of one category that are not marked as remembered.
  Future<List<Flashcard>> getCards(
    int categoryId, {
    FlashcardOrder order = FlashcardOrder.random,
  });

  Future<void> setRemembered(int cardId, bool remembered);

  /// Deletes a category and all of its cards.
  Future<void> deleteCategory(int categoryId);

  /// Clears the remembered mark of every card in the category.
  Future<void> resetCategory(int categoryId);

  /// Makes each category in [decks] (by name) hold exactly those cards, and
  /// deletes the categories named in [removed]. A card keeps its remembered
  /// mark while its number stays the same, whatever happens to its text.
  Future<void> syncDecks(
    Map<String, List<FlashcardDraft>> decks, {
    Iterable<String> removed = const [],
  });
}
