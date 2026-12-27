import 'package:aio/data/drift_db/database.dart';
import 'package:aio/data/repo_impl/flashcard_repo_impl.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late FlashcardRepoImpl repo;

  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = FlashcardRepoImpl(db);
  });

  tearDown(() => db.close());

  Future<int> addCategory(String name, int cardCount) async {
    final id = await db
        .into(db.flashcardCategoryTable)
        .insert(
          FlashcardCategoryTableCompanion.insert(
            name: name,
            createdAt: DateTime(2026, 12, 27),
          ),
        );
    for (var i = 0; i < cardCount; i++) {
      await db
          .into(db.flashcardTable)
          .insert(
            FlashcardTableCompanion.insert(
              categoryId: id,
              title: '$name $i',
              explain: Value('because $i'),
            ),
          );
    }
    return id;
  }

  Future<List<(String, int, int)>> categories() async => [
    for (final c in await repo.watchCategories().first)
      (c.name, c.remaining, c.total),
  ];

  Future<List<String>> titles(int categoryId) async => [
    for (final c in await repo.getCards(
      categoryId,
      order: FlashcardOrder.sequential,
    ))
      c.title,
  ];

  test('counts cards per category, empty ones included', () async {
    await addCategory('a', 2);
    await addCategory('b', 0);
    expect(await categories(), [('a', 2, 2), ('b', 0, 0)]);
  });

  test('getCards returns only the cards of the category', () async {
    final a = await addCategory('a', 3);
    await addCategory('b', 2);
    expect(await titles(a), ['a 0', 'a 1', 'a 2']);
    final shuffled = await repo.getCards(a);
    expect(
      shuffled.map((c) => c.title),
      unorderedEquals(['a 0', 'a 1', 'a 2']),
    );
    expect(shuffled.first.explain, startsWith('because'));
  });

  test('remembered cards are hidden until reset', () async {
    final a = await addCategory('a', 3);
    final b = await addCategory('b', 1);
    final cards = await repo.getCards(a, order: FlashcardOrder.sequential);

    await repo.setRemembered(cards[1].id, true);
    await repo.setRemembered((await repo.getCards(b)).single.id, true);
    expect(await titles(a), ['a 0', 'a 2']);
    expect(await categories(), [('a', 2, 3), ('b', 0, 1)]);

    await repo.resetCategory(a);
    expect(await titles(a), ['a 0', 'a 1', 'a 2']);
    expect(await titles(b), isEmpty, reason: 'only category a was reset');
  });

  test('watchCategories emits again after a card is marked', () async {
    final a = await addCategory('a', 2);
    final remaining = repo.watchCategories().map((c) => c.single.remaining);
    final expectation = expectLater(remaining, emitsInOrder([2, 1]));
    final card = (await repo.getCards(a)).first;
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await repo.setRemembered(card.id, true);
    await expectation;
  });

  test('deleting a category deletes its cards', () async {
    final a = await addCategory('a', 2);
    await (db.delete(db.flashcardCategoryTable)
      ..where((t) => t.id.equals(a))).go();
    expect(await db.flashcardTable.count().getSingle(), 0);
  });

  for (final version in [1, 2, 3]) {
    test(
      'upgrading from schema $version creates the flashcard tables',
      () async {
        final old = AppDatabase.forTesting(
          NativeDatabase.memory(
            setup: (raw) {
              if (version >= 2) {
                final v3 =
                    version == 3
                        ? ", mode TEXT NOT NULL DEFAULT 'two_way', "
                            "languages TEXT NOT NULL DEFAULT ''"
                        : '';
                raw.execute('''
                CREATE TABLE transcript_table (
                  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                  name TEXT NOT NULL,
                  created_at INTEGER NOT NULL,
                  duration_ms INTEGER NOT NULL DEFAULT 0,
                  language_a TEXT NOT NULL,
                  language_b TEXT NOT NULL$v3)''');
              }
              raw.execute('PRAGMA user_version = $version');
            },
          ),
        );
        expect(await FlashcardRepoImpl(old).watchCategories().first, isEmpty);
        expect(await old.flashcardTable.count().getSingle(), 0);
        await old.close();
      },
    );
  }

  test('upgrading from schema 4 adds the card number', () async {
    final old = AppDatabase.forTesting(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute('''
          CREATE TABLE flashcard_category_table (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            created_at INTEGER NOT NULL)''');
          raw.execute('''
          CREATE TABLE flashcard_table (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            category_id INTEGER NOT NULL
              REFERENCES flashcard_category_table (id) ON DELETE CASCADE,
            title TEXT NOT NULL,
            explain TEXT NOT NULL DEFAULT '',
            remembered_at INTEGER)''');
          raw.execute(
            "INSERT INTO flashcard_category_table VALUES (1, 'Set', 0)",
          );
          raw.execute(
            "INSERT INTO flashcard_table VALUES (1, 1, 'Kept', '', NULL)",
          );
          raw.execute('PRAGMA user_version = 4');
        },
      ),
    );
    final row = await old.select(old.flashcardTable).getSingle();
    expect((row.title, row.number), ('Kept', null));
    await old.close();
  });
}
