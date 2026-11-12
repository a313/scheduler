import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/transcript_bubble.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

/// Background colors that tell languages apart (rule 5.4).
class LanguagePalette {
  final String languageA;
  final String languageB;

  const LanguagePalette(this.languageA, this.languageB);

  static const _colorA = Color(0xFF2F80ED);
  static const _colorB = Color(0xFFF2994A);

  Color accent(BuildContext context, String? language) {
    if (language == languageA) return _colorA;
    if (language == languageB) return _colorB;
    return context.neutral600;
  }

  Color background(BuildContext context, String? language) => accent(
    context,
    language,
  ).withValues(alpha: context.isLightMode ? 0.14 : 0.28);

  /// Language A on the left, language B on the right.
  bool isEnd(String? language) => language == languageB;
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
    final isEnd = palette.isEnd(lang);
    final accent = palette.accent(context, lang);
    final language = lang == null ? null : TranslateLanguage.of(lang);

    final header = [
      if (bubble.speaker != null) '${'Speaker'.tr} ${bubble.speaker}',
      if (language != null) '${language.flag} ${language.code.toUpperCase()}',
    ].join(' · ');

    final waitingTranslation =
        bubble.needsTranslation &&
        bubble.translationText.isEmpty &&
        !bubble.closed;

    return Align(
      alignment: isEnd ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.screenWidth * 0.82),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
          decoration: BoxDecoration(
            color: palette.background(context, lang),
            border: Border.all(color: accent.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isEnd ? 16 : 4),
              bottomRight: Radius.circular(isEnd ? 4 : 16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (header.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    header,
                    style: AppFonts.pSuperSmall.copyWith(color: accent),
                  ),
                ),
              _TwoPartText(
                finalText: bubble.original,
                pendingText: bubble.originalPending,
                style: AppFonts.pMedium.copyWith(color: context.neutral1100),
                pendingColor: context.neutral600,
              ),
              if (bubble.translationText.isNotEmpty || waitingTranslation) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Divider(
                    height: 1,
                    color: accent.withValues(alpha: 0.3),
                  ),
                ),
                if (waitingTranslation)
                  Text(
                    '…',
                    style: AppFonts.pSmall.copyWith(color: context.neutral600),
                  )
                else
                  _TwoPartText(
                    finalText: bubble.translation,
                    pendingText: bubble.translationPending,
                    style: AppFonts.pSmall.copyWith(color: context.neutral900),
                    pendingColor: context.neutral600,
                  ),
              ],
            ],
          ),
        ),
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
