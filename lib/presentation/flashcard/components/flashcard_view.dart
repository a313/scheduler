import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'highlight_text.dart';

/// One card. Tapping it, or the button at the bottom, toggles the explanation.
class FlashcardView extends StatelessWidget {
  const FlashcardView({
    super.key,
    required this.card,
    required this.showExplain,
    required this.onToggleExplain,
    required this.onRemember,
  });

  final Flashcard card;
  final bool showExplain;
  final VoidCallback onToggleExplain;
  final VoidCallback onRemember;

  @override
  Widget build(BuildContext context) {
    final hasExplain = card.explain.isNotEmpty;
    final textColor = context.neutral1100;
    return Container(
      decoration: BoxDecoration(
        color: context.neutral100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.neutral300),
        boxShadow: [
          BoxShadow(
            color: context.neutral1100.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: hasExplain ? onToggleExplain : null,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 68, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HighlightText(
                          card.title,
                          style: AppFonts.h500.copyWith(
                            color: textColor,
                            height: 1.6,
                          ),
                        ),
                        if (showExplain && hasExplain) ...[
                          const SizedBox(height: 16),
                          Divider(height: 1, color: context.neutral400),
                          const SizedBox(height: 16),
                          HighlightText(
                            card.explain,
                            style: AppFonts.pMedium.copyWith(
                              color: textColor,
                              height: 1.7,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              if (hasExplain)
                Padding(
                  padding: const EdgeInsets.all(8),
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
                      showExplain
                          ? 'Hide explanation'.tr
                          : 'Show explanation'.tr,
                    ),
                  ),
                ),
            ],
          ),
          Positioned(
            top: 12,
            right: 12,
            // The app uses Material 2, where IconButton cannot draw a border.
            child: Tooltip(
              message: 'Mark as remembered'.tr,
              child: OutlinedButton(
                onPressed: onRemember,
                style: OutlinedButton.styleFrom(
                  shape: const CircleBorder(),
                  side: BorderSide(color: context.funcBitterLemon, width: 2),
                  foregroundColor: context.funcBitterLemon,
                  backgroundColor: context.neutral100,
                  fixedSize: const Size.square(44),
                  minimumSize: const Size.square(44),
                  padding: EdgeInsets.zero,
                ),
                child: const Icon(Icons.check, size: 22),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
