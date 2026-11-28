import 'package:get/get.dart';

import 'package:mehngai_tracker/modules/api_check/api_check_view_model.dart';

class ApiCheckBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApiCheckViewModel>(() => ApiCheckViewModel(Get.find()));
  }
}
