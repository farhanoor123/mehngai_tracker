import 'package:get/get.dart';

import 'package:mehngai_tracker/data/repositories/area_repository.dart';
import 'package:mehngai_tracker/data/repositories/price_repository.dart';
import 'package:mehngai_tracker/modules/home/home_view_model.dart';
import 'package:mehngai_tracker/modules/main/main_view_model.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainViewModel>(() => MainViewModel());
    Get.lazyPut<HomeViewModel>(
      () => HomeViewModel(Get.find<PriceRepository>(), Get.find<AreaRepository>()),
    );
  }
}