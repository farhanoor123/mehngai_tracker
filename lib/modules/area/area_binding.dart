import 'package:get/get.dart';

import 'package:mehngai_tracker/modules/area/area_view_model.dart';

class AreaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AreaViewModel>(() => AreaViewModel(Get.find()));
  }
}