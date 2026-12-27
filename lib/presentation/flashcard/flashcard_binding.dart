import 'package:get/get.dart';

import 'flashcard_controller.dart';

class FlashcardBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FlashcardController>(() => FlashcardController(), fenix: true);
  }
}
