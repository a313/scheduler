import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/transcript_bubble.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/domain/repo_abs/transcript_repo_abs.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_scafold_appbar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../components/transcript_bubble_item.dart';
import '../components/transcript_history_item.dart';

/// Read-only view of a saved transcript. Argument: [TranscriptRecord].
class TranscriptDetailPage extends StatefulWidget {
  const TranscriptDetailPage({super.key});

  @override
  State<TranscriptDetailPage> createState() => _TranscriptDetailPageState();
}

class _TranscriptDetailPageState extends State<TranscriptDetailPage> {
  final record = Get.arguments as TranscriptRecord;
  late final Future<List<TranscriptBubble>> _bubbles = _load();

  Future<List<TranscriptBubble>> _load() async {
    final lines = await Get.find<TranscriptRepo>().getLines(record.id!);
    return [for (var i = 0; i < lines.length; i++) lines[i].toBubble(i)];
  }

  @override
  Widget build(BuildContext context) {
    final a = TranslateLanguage.of(record.languageA);
    final b = TranslateLanguage.of(record.languageB);
    final palette = LanguagePalette(record.languageA, record.languageB);
    final meta = AppFonts.pSmall.copyWith(color: context.neutral700);

    return BaseScaffoldAppBar(
      title: record.name,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${a.flag} ${a.code.toUpperCase()}  ⇄  '
                    '${b.flag} ${b.code.toUpperCase()}  ·  '
                    '${DateFormat('dd/MM/yyyy HH:mm').format(record.createdAt)}',
                    style: meta,
                  ),
                ),
                Icon(Icons.timer_outlined, size: 16, color: context.neutral700),
                const SizedBox(width: 4),
                Text(formatTranscriptDuration(record.duration), style: meta),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<TranscriptBubble>>(
              future: _bubbles,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                final bubbles = snapshot.data ?? const [];
                if (bubbles.isEmpty) {
                  return Center(
                    child: Text(
                      'Empty transcript'.tr,
                      style: AppFonts.pMedium.copyWith(
                        color: context.neutral700,
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  itemCount: bubbles.length,
                  itemBuilder:
                      (_, i) => TranscriptBubbleItem(
                        key: ValueKey(i),
                        bubble: bubbles[i],
                        palette: palette,
                      ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
