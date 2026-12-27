import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'highlight_text.dart';

/// One card, filling the screen. Tapping it, or the button at the bottom,
/// toggles the explanation.
class FlashcardView extends StatelessWidget {
  const FlashcardView({
    super.key,
    required this.card,
    required this.showExplain,
    required this.onToggleExplain,
  });

  final Flashcard card;
  final bool showExplain;
  final VoidCallback onToggleExplain;

  @override
  Widget build(BuildContext context) {
    final hasExplain = card.explain.isNotEmpty;
    final style = AppFonts.pMedium.copyWith(
      color: context.neutral1100,
      height: 1.5,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: hasExplain ? onToggleExplain : null,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HighlightText(card.title, style: style),
                  if (showExplain && hasExplain) ...[
                    const SizedBox(height: 16),
                    Divider(height: 1, color: context.neutral400),
                    const SizedBox(height: 16),
                    HighlightText(card.explain, style: style),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (hasExplain)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextButton.icon(
              onPressed: onToggleExplain,
              style: TextButton.styleFrom(
                foregroundColor: context.primaryDark,
                minimumSize: const Size.fromHeight(44),
              ),
              icon: Icon(
                showExplain
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 20,
              ),
              label: Text(
                showExplain ? 'Hide explanation'.tr : 'Show explanation'.tr,
              ),
            ),
          ),
      ],
    );
  }
}
