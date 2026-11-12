import 'package:aio/core/utils/util.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_scafold_appbar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../components/transcript_bubble_item.dart';
import 'meeting_controller.dart';

class MeetingPage extends GetView<MeetingController> {
  const MeetingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = LanguagePalette(
      controller.languageA.code,
      controller.languageB.code,
    );
    return BaseScaffoldAppBar(
      onPopInvoked: controller.onWillLeave,
      titleWidget: Text(
        '${controller.languageA.flag} ${controller.languageA.code.toUpperCase()}'
        '  ⇄  '
        '${controller.languageB.flag} ${controller.languageB.code.toUpperCase()}',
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
              builder: (c) {
                final bubbles = c.bubbles;
                if (bubbles.isEmpty) {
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
                // Reversed so the list sticks to the newest bubble.
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          item(c.languageA.flag, c.languageA.name, c.languageA.code),
          item(c.languageB.flag, c.languageB.name, c.languageB.code),
        ],
      ),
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
        final label = switch (c.status) {
          MeetingStatus.idle => 'Tap to record'.tr,
          MeetingStatus.connecting => 'Connecting…'.tr,
          MeetingStatus.recording => 'Recording · tap to stop'.tr,
          MeetingStatus.stopping => 'Stopping…'.tr,
        };
        final color = recording ? context.funcRadicalRed : context.primaryDark;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child:
                    c.isBusy
                        ? Padding(
                          padding: const EdgeInsets.all(18),
                          child: CircularProgressIndicator(color: color),
                        )
                        : FloatingActionButton(
                          heroTag: null,
                          shape: const CircleBorder(),
                          backgroundColor: color,
                          onPressed: c.onToggleRecord,
                          child: Icon(
                            recording ? Icons.stop_rounded : Icons.mic_rounded,
                            size: 36,
                            color: context.neutral100,
                          ),
                        ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: AppFonts.pSmall.copyWith(color: context.neutral700),
              ),
            ],
          ),
        );
      },
    );
  }
}
