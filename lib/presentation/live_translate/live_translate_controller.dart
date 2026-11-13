import 'package:aio/core/state_management/base_controller.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/domain/repo_abs/transcript_repo_abs.dart';
import 'package:aio/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'components/translate_setup_bottomsheet.dart';

class LiveTranslateController extends BaseController {
  TranscriptRepo get _repo => Get.find();

  List<TranscriptRecord> records = [];
  bool loading = true;

  @override
  void onReady() {
    loadRecords();
    super.onReady();
  }

  Future<void> loadRecords() async {
    try {
      records = await _repo.getAll();
    } catch (e) {
      debugPrint('Load transcripts failed: $e');
    }
    loading = false;
    update();
  }

  /// Shows the mode + language sheet (pre-filled with the last languages),
  /// saves the languages, then opens the meeting screen.
  Future<void> onTappedStart() async {
    final last =
        local.getTranslateLanguages().map(TranslateLanguage.of).toList();
    final config = await bottomSheet<TranslateConfig>(
      TranslateSetupBottomSheet(initial: last),
    );
    if (config == null || !config.mode.isValid(config.languages.length)) {
      return;
    }

    if (config.languages.isNotEmpty) {
      await local.savedTranslateLanguages(config.languages);
    }

    await Get.toNamed(Routes.meeting, arguments: config);
    await loadRecords();
  }

  void onTappedRecord(TranscriptRecord record) {
    Get.toNamed(Routes.transcriptDetail, arguments: record);
  }

  /// Called after the swipe animation, so the item leaves the list at once.
  Future<void> onDeleteRecord(TranscriptRecord record) async {
    records.remove(record);
    update();
    try {
      await _repo.delete(record.id!);
    } catch (e) {
      debugPrint('Delete transcript failed: $e');
      showSnackBar('Cannot delete transcript'.tr);
      await loadRecords();
    }
  }
}
