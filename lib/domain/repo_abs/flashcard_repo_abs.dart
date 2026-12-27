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

  /// Clears the remembered mark of every card in the category.
  Future<void> resetCategory(int categoryId);
}
