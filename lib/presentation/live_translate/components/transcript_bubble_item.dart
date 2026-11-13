import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/transcript_bubble.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:flutter/material.dart';

/// Background colors that tell languages apart (rule 5.4).
class LanguagePalette {
  /// Languages in the order they were picked; each gets its own color.
  final List<String> languages;

  const LanguagePalette(this.languages);

  factory LanguagePalette.of(TranslateConfig config) =>
      LanguagePalette(config.languages);

  static const _colors = [
    Color(0xFF2F80ED),
    Color(0xFFF2994A),
    Color(0xFF27AE60),
  ];

  Color accent(BuildContext context, String? language) {
    final i = language == null ? -1 : languages.indexOf(language);
    if (i < 0 || i >= _colors.length) return context.neutral600;
    return _colors[i];
  }

  Color background(BuildContext context, String? language) => accent(
    context,
    language,
  ).withValues(alpha: context.isLightMode ? 0.14 : 0.28);
}

class TranscriptBubbleItem extends StatelessWidget {
  const TranscriptBubbleItem({
    super.key,
    required this.bubble,
    required this.palette,
  });

  final TranscriptBubble bubble;
  final LanguagePalette palette;

  @override
  Widget build(BuildContext context) {
    final lang = bubble.language;
    final accent = palette.accent(context, lang);

    final waitingTranslation =
        bubble.needsTranslation &&
        bubble.translationText.isEmpty &&
        !bubble.closed;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: palette.background(context, lang),
        border: Border.all(color: accent.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _TwoPartText(
            finalText: bubble.original,
            pendingText: bubble.originalPending,
            style: AppFonts.pMedium.copyWith(color: context.neutral1100),
            pendingColor: context.neutral600,
          ),
          if (bubble.translationText.isNotEmpty || waitingTranslation) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Divider(height: 1, color: accent.withValues(alpha: 0.3)),
            ),
            if (waitingTranslation)
              Text(
                '…',
                style: AppFonts.pMedium.copyWith(color: context.neutral600),
              )
            else
              _TwoPartText(
                finalText: bubble.translation,
                pendingText: bubble.translationPending,
                style: AppFonts.pMedium.copyWith(color: context.neutral900),
                pendingColor: context.neutral600,
              ),
          ],
        ],
      ),
    );
  }
}

/// Final text in normal color, non-final text dimmed.
class _TwoPartText extends StatelessWidget {
  const _TwoPartText({
    required this.finalText,
    required this.pendingText,
    required this.style,
    required this.pendingColor,
  });

  final String finalText;
  final String pendingText;
  final TextStyle style;
  final Color pendingColor;

  @override
  Widget build(BuildContext context) {
    final first = finalText.trimLeft();
    final second = first.isEmpty ? pendingText.trimLeft() : pendingText;
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: first),
          TextSpan(text: second, style: TextStyle(color: pendingColor)),
        ],
      ),
    );
  }
}
