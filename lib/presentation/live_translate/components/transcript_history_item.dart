import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// `1:05:09` or `05:09`.
String formatTranscriptDuration(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  final h = d.inHours;
  final m = d.inMinutes.remainder(60);
  final s = d.inSeconds.remainder(60);
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
}

/// Mode + languages in one line, e.g. `🇻🇳 VI ⇄ 🇰🇷 KO`,
/// `🇰🇷 KO, 🇬🇧 EN → 🇻🇳 VI` or `Transcript · 🇻🇳 VI`.
/// [names] uses full language names instead of codes.
String describeTranslateConfig(TranslateConfig config, {bool names = false}) {
  final langs = config.languages.map(TranslateLanguage.of).toList();
  String label(TranslateLanguage l) =>
      '${l.flag} ${names ? l.name : l.code.toUpperCase()}';
  switch (config.mode) {
    case TranslateMode.transcript:
      return [
        'Transcript'.tr,
        if (langs.isNotEmpty) langs.map(label).join(', '),
      ].join('  ·  ');
    case TranslateMode.oneWay:
      final sources = langs.skip(1).map(label).join(', ');
      return '${sources.isEmpty ? '' : '$sources '}→ ${label(langs.first)}';
    case TranslateMode.twoWay:
      return '${label(langs[0])}  ⇄  ${label(langs[1])}';
  }
}

/// One saved transcript: name, time, languages and duration.
class TranscriptHistoryItem extends StatelessWidget {
  const TranscriptHistoryItem({
    super.key,
    required this.record,
    required this.onTap,
  });

  final TranscriptRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final meta = AppFonts.pSmall.copyWith(color: context.neutral700);
    return Material(
      color: context.neutral100,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.h300.copyWith(color: context.neutral1100),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('dd/MM/yyyy HH:mm').format(record.createdAt),
                      style: meta,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      describeTranslateConfig(record.config, names: true),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: meta,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: context.neutral700,
                  ),
                  const SizedBox(width: 4),
                  Text(formatTranscriptDuration(record.duration), style: meta),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
