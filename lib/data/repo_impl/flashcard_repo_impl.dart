import 'package:aio/data/drift_db/database.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:collection/collection.dart';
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
          ..orderBy(switch (order) {
            FlashcardOrder.random => [(t) => OrderingTerm.random()],
            FlashcardOrder.sequential => [
              (t) => OrderingTerm.asc(t.number),
              (t) => OrderingTerm.asc(t.id),
            ],
          });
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
  Future<void> deleteCategory(int categoryId) {
    return (_db.delete(_db.flashcardCategoryTable)
      ..where((t) => t.id.equals(categoryId))).go();
  }

  @override
  Future<void> resetCategory(int categoryId) {
    return (_db.update(_db.flashcardTable)..where(
      (t) => t.categoryId.equals(categoryId),
    )).write(const FlashcardTableCompanion(rememberedAt: Value(null)));
  }

  @override
  Future<void> syncDecks(
    Map<String, List<FlashcardDraft>> decks, {
    Iterable<String> removed = const [],
  }) {
    final names = removed.toList();
    return _db.transaction(() async {
      // Their cards go with them (ON DELETE CASCADE).
      await (_db.delete(_db.flashcardCategoryTable)
        ..where((t) => t.name.isIn(names))).go();
      for (final MapEntry(key: name, value: drafts) in decks.entries) {
        await _syncCards(await _categoryId(name), drafts);
      }
    });
  }

  /// Id of the category called [name], creating it if needed.
  Future<int> _categoryId(String name) async {
    final found =
        await (_db.select(_db.flashcardCategoryTable)
              ..where((t) => t.name.equals(name))
              ..orderBy([(t) => OrderingTerm.asc(t.id)])
              ..limit(1))
            .getSingleOrNull();
    if (found != null) return found.id;
    return _db
        .into(_db.flashcardCategoryTable)
        .insert(
          FlashcardCategoryTableCompanion.insert(
            name: name,
            createdAt: DateTime.now(),
          ),
        );
  }

  Future<void> _syncCards(int categoryId, List<FlashcardDraft> drafts) async {
    final rows =
        await (_db.select(_db.flashcardTable)
              ..where((t) => t.categoryId.equals(categoryId))
              ..orderBy([(t) => OrderingTerm.asc(t.id)]))
            .get();
    final numbered = {
      for (final row in rows)
        if (row.number != null) row.number!: row,
    };
    // Stored before cards had numbers: found by title, once.
    final unnumbered = groupBy(
      rows.where((row) => row.number == null),
      (row) => row.title,
    );

    for (final draft in drafts) {
      var row = numbered.remove(draft.number);
      final sameTitle = unnumbered[draft.title];
      if (row == null && sameTitle != null && sameTitle.isNotEmpty) {
        row = sameTitle.removeAt(0);
      }

      final card = FlashcardTableCompanion(
        categoryId: Value(categoryId),
        number: Value(draft.number),
        title: Value(draft.title),
        explain: Value(draft.explain),
      );
      if (row == null) {
        await _db.into(_db.flashcardTable).insert(card);
      } else {
        final id = row.id;
        await (_db.update(_db.flashcardTable)
          ..where((t) => t.id.equals(id))).write(card);
      }
    }

    final gone = [
      ...numbered.values.map((row) => row.id),
      for (final same in unnumbered.values) ...same.map((row) => row.id),
    ];
    await (_db.delete(_db.flashcardTable)..where((t) => t.id.isIn(gone))).go();
  }
}
