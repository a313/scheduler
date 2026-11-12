import 'package:get/get.dart';

import 'live_translate_controller.dart';

class LiveTranslateBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LiveTranslateController>(
      () => LiveTranslateController(),
      fenix: true,
    );
  }
}
