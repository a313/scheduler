import 'dart:async';

import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:aio/lang/languages.dart';
import 'package:aio/presentation/flashcard/flashcard_binding.dart';
import 'package:aio/presentation/flashcard/flashcard_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

class _FakeRepo extends FlashcardRepo {
  @override
  Future<void> syncDecks(
    Map<String, List<FlashcardDraft>> decks, {
    Iterable<String> removed = const [],
  }) async {}

  _FakeRepo(this.sets);

  /// Card titles per category id.
  final Map<int, List<String>> sets;
  final remembered = <int>{};
  final _changes = StreamController<void>.broadcast();

  int _id(int category, int i) => category * 100 + i;

  List<FlashcardCategory> _categories() => [
    for (final e in sets.entries)
      FlashcardCategory(
        id: e.key,
        name: 'Set ${e.key}',
        total: e.value.length,
        remaining:
            e.value.length -
            remembered.where((id) => id ~/ 100 == e.key).length,
      ),
  ];

  @override
  Stream<List<FlashcardCategory>> watchCategories() async* {
    yield _categories();
    yield* _changes.stream.map((_) => _categories());
  }

  @override
  Future<List<Flashcard>> getCards(
    int categoryId, {
    FlashcardOrder order = FlashcardOrder.random,
  }) async => [
    for (final (i, title) in sets[categoryId]!.indexed)
      if (!remembered.contains(_id(categoryId, i)))
        Flashcard(
          id: _id(categoryId, i),
          title: title,
          explain: 'why *$title*',
        ),
  ];

  @override
  Future<void> setRemembered(int cardId, bool value) async {
    value ? remembered.add(cardId) : remembered.remove(cardId);
    _changes.add(null);
  }

  @override
  Future<void> deleteCategory(int categoryId) async {
    sets.remove(categoryId);
    _changes.add(null);
  }

  @override
  Future<void> resetCategory(int categoryId) async {
    remembered.removeWhere((id) => id ~/ 100 == categoryId);
    _changes.add(null);
  }
}

void main() {
  tearDown(Get.reset);

  Future<void> open(WidgetTester tester, Map<int, List<String>> sets) async {
    Get.put<FlashcardRepo>(_FakeRepo(sets));
    FlashcardBinding().dependencies();
    await tester.pumpWidget(
      GetMaterialApp(
        translations: Languages(),
        locale: const Locale('en', 'US'),
        home: const FlashcardPage(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder text(String value) => find.text(value, findRichText: true);

  Future<void> swipe(
    WidgetTester tester,
    double dx, [
    PointerDeviceKind? kind,
  ]) async {
    await tester.fling(
      find.byType(PageView),
      Offset(dx, 0),
      1000,
      deviceKind: kind ?? PointerDeviceKind.touch,
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows a placeholder without categories', (tester) async {
    await open(tester, {});
    expect(text('No flashcard sets yet'), findsOneWidget);
  });

  testWidgets('a single category can be opened from the category list', (
    tester,
  ) async {
    await open(tester, {
      1: ['one', 'two'],
    });
    expect(find.byType(PageView), findsNothing);
    await tester.tap(text('Set 1'));
    await tester.pumpAndSettle();
    expect(text('Set 1'), findsOneWidget);
    expect(text('one'), findsOneWidget);
    expect(text('1 / 2'), findsOneWidget);
  });

  testWidgets('several categories are listed, then opened', (tester) async {
    await open(tester, {
      1: ['one'],
      2: ['uno', 'dos'],
    });
    expect(find.byType(PageView), findsNothing);
    expect(text('2 of 2 cards left'), findsOneWidget);

    await tester.tap(text('Set 2'));
    await tester.pumpAndSettle();
    expect(text('uno'), findsOneWidget);

    await tester.tap(find.byTooltip('Mark as remembered'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(text('1 of 2 cards left'), findsOneWidget);
  });

  testWidgets('explanation is shown by default and can be toggled', (
    tester,
  ) async {
    await open(tester, {
      1: ['one', 'two'],
    });
    expect(text('why one'), findsOneWidget);

    await tester.tap(text('Hide explanation'));
    await tester.pumpAndSettle();
    expect(text('why one'), findsNothing);

    await swipe(tester, -400);
    expect(text('two'), findsOneWidget);
    expect(text('why two'), findsNothing, reason: 'choice is kept');

    await tester.tap(text('two'));
    await tester.pumpAndSettle();
    expect(text('why two'), findsOneWidget);
  });

  testWidgets('swipes both ways and wraps around, also with a mouse', (
    tester,
  ) async {
    await open(tester, {
      1: ['one', 'two', 'three'],
    });
    await swipe(tester, 400);
    expect(text('3 / 3'), findsOneWidget);
    await swipe(tester, -400, PointerDeviceKind.mouse);
    expect(text('1 / 3'), findsOneWidget);
    expect(text('one'), findsOneWidget);
  });

  testWidgets('remember, undo, finish and study again', (tester) async {
    await open(tester, {
      1: ['one', 'two', 'three'],
    });
    final mark = find.byTooltip('Mark as remembered');
    await swipe(tester, -400);
    await swipe(tester, -400);

    // Marking the last card goes on to the first one.
    await tester.tap(mark);
    await tester.pumpAndSettle();
    expect(text('1 / 2'), findsOneWidget);
    expect(text('one'), findsOneWidget);

    await tester.tap(text('Undo'));
    await tester.pumpAndSettle();
    expect(text('3 / 3'), findsOneWidget);
    expect(text('three'), findsOneWidget);
    expect(text('Undo'), findsNothing);

    for (var i = 0; i < 3; i++) {
      await tester.tap(mark);
      await tester.pumpAndSettle();
    }
    expect(text('You remember every card in this set'), findsOneWidget);

    // Undo from the finished screen brings the pager back.
    await tester.tap(text('Undo'));
    await tester.pumpAndSettle();
    expect(text('1 / 1'), findsOneWidget);
    await tester.tap(mark);
    await tester.pumpAndSettle();

    await tester.tap(text('Study again'));
    await tester.pumpAndSettle();
    expect(text('1 / 3'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
