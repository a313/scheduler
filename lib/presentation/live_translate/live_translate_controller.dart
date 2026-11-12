import 'package:aio/core/state_management/base_controller.dart';
import 'package:aio/domain/entities/transcript_record.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/domain/repo_abs/transcript_repo_abs.dart';
import 'package:aio/routes/routes.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'components/language_picker_bottomsheet.dart';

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

  /// Shows the language checklist (pre-filled with the last pair), saves the
  /// choice, then opens the meeting screen.
  Future<void> onTappedStart() async {
    final last =
        local.getTranslateLanguages().map(TranslateLanguage.of).toList();
    final result = await bottomSheet<List<TranslateLanguage>>(
      LanguagePickerBottomSheet(initial: last),
    );
    if (result == null || result.length != 2) return;

    final [a, b] = result;
    await local.savedTranslateLanguages(a.code, b.code);

    await Get.toNamed(Routes.meeting, arguments: [a, b]);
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
