import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_scafold_appbar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../components/transcript_bubble_item.dart';
import '../components/transcript_history_item.dart';
import 'meeting_controller.dart';

class MeetingPage extends GetView<MeetingController> {
  const MeetingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = LanguagePalette.of(controller.config);
    return BaseScaffoldAppBar(
      onPopInvoked: controller.onWillLeave,
      titleWidget: Text(
        describeTranslateConfig(controller.config),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      actions: [
        GetBuilder<MeetingController>(
          builder:
              (c) => IconButton(
                tooltip: 'Clear'.tr,
                onPressed:
                    c.bubbles.isEmpty || c.isRecording || c.isBusy
                        ? null
                        : c.clearTranscript,
                icon: const Icon(Icons.delete_sweep_outlined),
              ),
        ),
      ],
      body: Column(
        children: [
          _Legend(palette: palette),
          Expanded(
            child: GetBuilder<MeetingController>(
              id: MeetingController.finishedId,
              builder: (c) {
                if (c.isTranscriptEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        c.isRecording
                            ? 'Listening…'.tr
                            : 'Tap the microphone to start'.tr,
                        textAlign: TextAlign.center,
                        style: AppFonts.pMedium.copyWith(
                          color: context.neutral700,
                        ),
                      ),
                    ),
                  );
                }
                final bubbles = c.finishedBubbles;
                // Reversed so the list sticks to the newest bubble.
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  itemCount: bubbles.length,
                  itemBuilder: (_, i) {
                    final bubble = bubbles[bubbles.length - 1 - i];
                    return TranscriptBubbleItem(
                      key: ValueKey(bubble.id),
                      bubble: bubble,
                      palette: palette,
                    );
                  },
                );
              },
            ),
          ),
          _ActiveBubbles(palette: palette),
          const _RecordBar(),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.palette});

  final LanguagePalette palette;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<MeetingController>();
    Widget item(String flag, String name, String code) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: palette.accent(context, code),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          '$flag $name',
          style: AppFonts.pSmall.copyWith(color: context.neutral900),
        ),
      ],
    );
    final langs = c.languages;
    if (langs.isEmpty) return const SizedBox.shrink();
    final items = [
      for (final (i, l) in langs.indexed)
        item(
          l.flag,
          c.mode == TranslateMode.oneWay && i == 0
              ? '${l.name} (${'Target'.tr})'
              : l.name,
          l.code,
        ),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(spacing: 16, runSpacing: 4, children: items),
    );
  }
}

/// Bubbles still being spoken / translated: outside the list, always pinned
/// right above the record bar. Rebuilt on every token.
class _ActiveBubbles extends StatelessWidget {
  const _ActiveBubbles({required this.palette});

  final LanguagePalette palette;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(
      id: MeetingController.activeId,
      builder: (c) {
        final bubbles = c.activeBubbles;
        if (bubbles.isEmpty) return const SizedBox.shrink();
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: context.screenHeight * 0.4),
          child: SingleChildScrollView(
            reverse: true,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final bubble in bubbles)
                  TranscriptBubbleItem(
                    key: ValueKey(bubble.id),
                    bubble: bubble,
                    palette: palette,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RecordBar extends StatelessWidget {
  const _RecordBar();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(
      builder: (c) {
        final recording = c.isRecording;
        final color = recording ? context.funcRadicalRed : context.primaryDark;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
          child: SizedBox(
            width: 56,
            height: 56,
            child:
                c.isBusy
                    ? Padding(
                      padding: const EdgeInsets.all(14),
                      child: CircularProgressIndicator(color: color),
                    )
                    : FloatingActionButton(
                      heroTag: null,
                      shape: const CircleBorder(),
                      backgroundColor: color,
                      tooltip: recording ? 'Stop'.tr : 'Record'.tr,
                      onPressed: c.onToggleRecord,
                      child: Icon(
                        recording ? Icons.stop_rounded : Icons.mic_rounded,
                        size: 28,
                        color: context.neutral100,
                      ),
                    ),
          ),
        );
      },
    );
  }
}
