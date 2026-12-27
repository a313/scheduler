import 'dart:async';

import 'package:aio/core/state_management/base_controller.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'deck/flashcard_deck_page.dart';

class FlashcardController extends BaseController {
  FlashcardRepo get _repo => Get.find();

  List<FlashcardCategory> categories = [];
  bool loading = true;
  StreamSubscription<List<FlashcardCategory>>? _subscription;

  @override
  void onInit() {
    super.onInit();
    _subscription = _repo.watchCategories().listen(
      (value) {
        categories = value;
        loading = false;
        update();
      },
      onError: (Object e) {
        debugPrint('Load flashcard categories failed: $e');
        loading = false;
        update();
        showSnackBar('Cannot load flashcards'.tr);
      },
    );
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  void onTappedCategory(FlashcardCategory category) {
    Get.to(() => FlashcardDeckPage(category: category));
  }
}
