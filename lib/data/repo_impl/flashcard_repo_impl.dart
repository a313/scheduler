import 'package:aio/data/drift_db/database.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:drift/drift.dart';

/// Stores flashcards in the drift tables `flashcard_category_table` and
/// `flashcard_table`.
class FlashcardRepoImpl extends FlashcardRepo {
  FlashcardRepoImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<FlashcardCategory>> watchCategories() {
    final categories = _db.flashcardCategoryTable;
    final cards = _db.flashcardTable;
    final total = cards.id.count();
    final remaining = cards.id.count(filter: cards.rememberedAt.isNull());

    final query =
        _db.select(categories).join([
            leftOuterJoin(
              cards,
              cards.categoryId.equalsExp(categories.id),
              useColumns: false,
            ),
          ])
          ..addColumns([total, remaining])
          ..groupBy([categories.id])
          ..orderBy([OrderingTerm.asc(categories.id)]);

    return query.watch().map(
      (rows) =>
          rows.map((row) {
            final category = row.readTable(categories);
            return FlashcardCategory(
              id: category.id,
              name: category.name,
              total: row.read(total) ?? 0,
              remaining: row.read(remaining) ?? 0,
            );
          }).toList(),
    );
  }

  @override
  Future<List<Flashcard>> getCards(
    int categoryId, {
    FlashcardOrder order = FlashcardOrder.random,
  }) async {
    final query =
        _db.select(_db.flashcardTable)
          ..where(
            (t) => t.categoryId.equals(categoryId) & t.rememberedAt.isNull(),
          )
          ..orderBy([
            (t) => switch (order) {
              FlashcardOrder.random => OrderingTerm.random(),
              FlashcardOrder.sequential => OrderingTerm.asc(t.id),
            },
          ]);
    final rows = await query.get();
    return rows
        .map((r) => Flashcard(id: r.id, title: r.title, explain: r.explain))
        .toList();
  }

  @override
  Future<void> setRemembered(int cardId, bool remembered) {
    return (_db.update(_db.flashcardTable)
      ..where((t) => t.id.equals(cardId))).write(
      FlashcardTableCompanion(
        rememberedAt: Value(remembered ? DateTime.now() : null),
      ),
    );
  }

  @override
  Future<void> resetCategory(int categoryId) {
    return (_db.update(_db.flashcardTable)..where(
      (t) => t.categoryId.equals(categoryId),
    )).write(const FlashcardTableCompanion(rememberedAt: Value(null)));
  }
}
