import 'dart:convert';

import 'package:aio/core/utils/flashcard_markdown_parser.dart';
import 'package:aio/core/utils/highlight_parser.dart';
import 'package:aio/data/drift_db/database.dart';
import 'package:aio/data/repo_impl/flashcard_repo_impl.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/local_data_repo_abs.dart';
import 'package:aio/domain/usecases/flashcard_docs_sync.dart';
import 'package:aio/domain/usecases/local_usecase.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// The files of one build of the app.
class _Bundle extends CachingAssetBundle {
  _Bundle(this.files);

  final Map<String, String> files;

  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      return const StandardMessageCodec().encodeMessage({
        for (final name in files.keys)
          'assets/docs/$name': [
            {'asset': 'assets/docs/$name'},
          ],
      })!;
    }
    final text = files[key.substring('assets/docs/'.length)]!;
    return ByteData.sublistView(utf8.encode(text));
  }
}

class _Local extends Fake implements LocalDataRepo {
  int? version;
  List<String>? names;

  @override
  int? getFlashcardDocsVersion() => version;

  @override
  List<String>? getFlashcardDocsNames() => names;

  @override
  Future<void> savedFlashcardDocs(int databaseVersion, List<String> n) async {
    version = databaseVersion;
    names = n;
  }
}

void main() {
  group('parseFlashcardMarkdown', () {
    test('splits cards, keeping numbered lists in the explanation', () {
      final cards = parseFlashcardMarkdown('''
# Heading

1. What returns *503*?

*Retry* with backoff.

Steps:
1. wait
2. retry

---

2. What is **MCP**?
on two lines

A protocol, see **kwargs, **other.
''');

      expect(cards.map((c) => c.title), [
        'What returns *503*?',
        'What is *MCP*?\non two lines',
      ]);
      expect(
        cards.first.explain,
        '*Retry* with backoff.\n\nSteps:\n1. wait\n2. retry',
      );
      expect(cards.last.explain, 'A protocol, see **kwargs, **other.');
    });

    test('reads the number of No. cards, in any order', () {
      final cards = parseFlashcardMarkdown('''
No.1 First

a

1. a list

2. not a card

No.10 Added in the middle

b
No.2. Second

No.2 Repeated
''');

      expect(cards.map((c) => (c.number, c.title)), [
        (1, 'First'),
        (10, 'Added in the middle'),
        (2, 'Second'),
        (null, 'Repeated'),
      ]);
      expect(cards.first.explain, 'a\n\n1. a list\n\n2. not a card');
    });

    test('keeps highlights of the explanation', () {
      final explain =
          parseFlashcardMarkdown(
            '1. A\n\n*Automatically retry* it.',
          ).single.explain;

      expect(parseHighlight(explain).first, (
        text: 'Automatically retry',
        highlighted: true,
      ));
    });
  });

  group('FlashcardDocsSync', () {
    late AppDatabase db;
    late FlashcardRepoImpl repo;
    late _Local local;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = FlashcardRepoImpl(db);
      local = _Local();
    });
    tearDown(() => db.close());

    Future<void> launch(int version, Map<String, String> files) =>
        FlashcardDocsSync(
          repo,
          LocalUseCases(local),
          _Bundle(files),
        ).sync(version);

    Future<Map<String, List<Flashcard>>> stored() async => {
      for (final c in await repo.watchCategories().first)
        c.name: await repo.getCards(c.id, order: FlashcardOrder.sequential),
    };

    test('imports each file as a category', () async {
      await launch(4, {
        'Bộ thẻ.md': '1. A\n\na',
        'Other.md': '1. B\n\nb',
        'notes.txt': '1. not a deck',
      });

      final decks = await stored();
      expect(decks.keys, unorderedEquals(['Bộ thẻ', 'Other']));
      expect(decks['Bộ thẻ']!.single.explain, 'a');
    });

    test('reads the files again only for a new database version', () async {
      await launch(4, {'Set.md': '1. Keep\n\nold\n\n2. Drop\n\nx'});
      await repo.setRemembered((await stored())['Set']!.first.id, true);

      const changed = {'Set.md': '1. Keep\n\nnew\n\n2. Added\n\ny'};
      await launch(4, changed);
      expect((await stored())['Set']!.single.title, 'Drop');

      await launch(5, changed);
      // "Keep" is still remembered, so only the new card is left to study.
      expect((await stored())['Set']!.single.title, 'Added');
      final category = (await repo.watchCategories().first).single;
      expect((category.total, category.remaining), (2, 1));
      await repo.resetCategory(category.id);
      expect((await stored())['Set']!.first.explain, 'new');
    });

    test('a card with the same number stays remembered when edited', () async {
      await launch(5, {'Set.md': 'No.1 Old title\n\na\n\nNo.2 Other\n\nb'});
      await repo.setRemembered((await stored())['Set']!.first.id, true);

      await launch(6, {'Set.md': 'No.2 Other\n\nb\n\nNo.1 New title\n\nz'});

      expect((await stored())['Set']!.single.title, 'Other');
      final category = (await repo.watchCategories().first).single;
      expect((category.total, category.remaining), (2, 1));
      await repo.resetCategory(category.id);
      // Sequential order follows the numbers, not the file.
      expect((await stored())['Set']!.map((c) => c.title), [
        'New title',
        'Other',
      ]);
    });

    test('a card stored without a number is found by its title', () async {
      await repo.syncDecks({
        'Set': const [FlashcardDraft(title: 'Same', explain: 'a')],
      });
      final id = (await stored())['Set']!.single.id;

      await launch(5, {'Set.md': 'No.7 Same\n\nb'});
      await launch(6, {'Set.md': 'No.7 Renamed\n\nb'});

      final card = (await stored())['Set']!.single;
      expect((card.id, card.title, card.explain), (id, 'Renamed', 'b'));
    });

    test('removes only the categories whose file is gone', () async {
      await repo.syncDecks({
        'Manual': const [FlashcardDraft(title: 'M', explain: '')],
      });
      await launch(4, {'A.md': '1. A', 'B.md': '1. B', 'C.md': '1. C'});

      // B has lost its cards by mistake, C was deleted.
      await launch(5, {'A.md': '1. A', 'B.md': 'oops'});

      expect((await stored()).keys, unorderedEquals(['Manual', 'A', 'B']));
      expect((await stored())['B'], hasLength(1));
    });
  });
}
