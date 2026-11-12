import 'package:aio/core/utils/util.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_button.dart';
import 'package:aio/widgets/base/base_scafold_appbar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'components/transcript_history_item.dart';
import 'live_translate_controller.dart';

/// Entry of the live translation feature: saved transcripts + Start.
class LiveTranslatePage extends GetView<LiveTranslateController> {
  const LiveTranslatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffoldAppBar(
      title: 'Live Translate'.tr,
      body: Column(
        children: [
          Expanded(
            child: GetBuilder<LiveTranslateController>(
              builder: (c) {
                if (c.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (c.records.isEmpty) return const _EmptyHistory();
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: c.records.length,
                  separatorBuilder:
                      (_, _) => Divider(
                        height: 1,
                        indent: 16,
                        color: context.neutral200,
                      ),
                  itemBuilder: (_, i) {
                    final record = c.records[i];
                    return Dismissible(
                      key: ValueKey(record.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) => c.onDeleteRecord(record),
                      background: Container(
                        color: context.funcRadicalRed,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Icon(
                          Icons.delete_outline,
                          color: context.neutral100,
                        ),
                      ),
                      child: TranscriptHistoryItem(
                        record: record,
                        onTap: () => c.onTappedRecord(record),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: BaseButton.largePrimary(
              title: 'Start'.tr,
              onPressed: controller.onTappedStart,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/svg/Regular/Translate.svg',
              width: 96,
              height: 96,
              colorFilter: ColorFilter.mode(
                context.neutral600,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No saved transcripts yet'.tr,
              textAlign: TextAlign.center,
              style: AppFonts.h400.copyWith(color: context.neutral1100),
            ),
            const SizedBox(height: 8),
            Text(
              'Real-time two-way translation for meetings'.tr,
              textAlign: TextAlign.center,
              style: AppFonts.pSmall.copyWith(color: context.neutral700),
            ),
          ],
        ),
      ),
    );
  }
}
