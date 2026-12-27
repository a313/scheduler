import 'dart:ui';

import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_scafold_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../components/flashcard_view.dart';
import 'flashcard_deck_controller.dart';

/// Swipeable cards of one category.
class FlashcardDeckPage extends StatelessWidget {
  const FlashcardDeckPage({super.key, required this.category});

  final FlashcardCategory category;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FlashcardDeckController>(
      init: FlashcardDeckController(category.id),
      global: false,
      // A local controller is not closed by GetBuilder itself.
      dispose: (state) => state.controller?.onDelete(),
      builder:
          (c) => BaseScaffoldAppBar(
            title: category.name,
            backgroundColor: context.neutral200,
            actions: [
              if (c.cards.isNotEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Text(
                      '${c.index + 1} / ${c.cards.length}',
                      style: AppFonts.pSmall.copyWith(color: Colors.white),
                    ),
                  ),
                ),
            ],
            body: _body(context, c),
          ),
    );
  }

  Widget _body(BuildContext context, FlashcardDeckController c) {
    if (c.loading) return const Center(child: CircularProgressIndicator());
    return Column(
      children: [
        Expanded(child: c.cards.isEmpty ? _finished(context, c) : _pager(c)),
        if (c.cards.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Swipe to change cards'.tr,
              style: AppFonts.pSmall.copyWith(color: context.neutral800),
            ),
          ),
        if (c.undoCard != null) _UndoBar(onUndo: c.onUndo),
      ],
    );
  }

  Widget _pager(FlashcardDeckController c) {
    return Builder(
      builder:
          (context) => ScrollConfiguration(
            // Desktop has no arrows, so the mouse must be able to swipe.
            behavior: ScrollConfiguration.of(
              context,
            ).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
            child: PageView.builder(
              key: ValueKey(c.revision),
              controller: c.pageController,
              onPageChanged: c.onPageChanged,
              itemCount: c.cards.length == 1 ? 1 : null,
              itemBuilder: (_, page) {
                final card = c.cards[page % c.cards.length];
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: FlashcardView(
                    card: card,
                    showExplain: c.showExplain,
                    onToggleExplain: c.toggleExplain,
                    onRemember: () => c.onRemember(card),
                  ),
                );
              },
            ),
          ),
    );
  }

  /// Nothing left to show: all remembered, or the category has no cards.
  Widget _finished(BuildContext context, FlashcardDeckController c) {
    final hasCards = category.total > 0;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              hasCards ? Icons.check_circle_outline : Icons.style_outlined,
              size: 88,
              color: hasCards ? context.funcBitterLemon : context.neutral700,
            ),
            const SizedBox(height: 16),
            Text(
              hasCards
                  ? 'You remember every card in this set'.tr
                  : 'This set has no cards'.tr,
              textAlign: TextAlign.center,
              style: AppFonts.h500.copyWith(color: context.neutral1100),
            ),
            if (hasCards) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: c.onStudyAgain,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.primaryDark,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(160, 48),
                ),
                child: Text('Study again'.tr),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _UndoBar extends StatelessWidget {
  const _UndoBar({required this.onUndo});

  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.only(left: 16, right: 4),
      height: 52,
      decoration: BoxDecoration(
        color: context.neutral1000,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Marked as remembered'.tr,
              style: AppFonts.pSmall.copyWith(color: context.neutral100),
            ),
          ),
          TextButton(
            onPressed: onUndo,
            style: TextButton.styleFrom(foregroundColor: context.primaryLight),
            child: Text('Undo'.tr),
          ),
        ],
      ),
    );
  }
}
