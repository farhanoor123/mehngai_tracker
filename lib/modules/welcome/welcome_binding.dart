import 'package:get/get.dart';

import 'package:mehngai_tracker/modules/welcome/welcome_view_model.dart';

class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelcomeViewModel>(() => WelcomeViewModel(Get.find()));
  }
}
