import 'package:get/get.dart';

import 'package:mehngai_tracker/modules/splash/splash_view_model.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashViewModel>(() => SplashViewModel(Get.find()));
  }
}
