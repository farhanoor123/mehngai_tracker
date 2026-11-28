import 'package:get/get.dart';

import 'package:mehngai_tracker/core/network/api_client.dart';
import 'package:mehngai_tracker/data/repositories/area_repository.dart';
import 'package:mehngai_tracker/data/repositories/price_repository.dart';
import 'package:mehngai_tracker/data/services/pbs_price_service.dart';

/// App shuru hote hi yeh cheezein ek baar bana li jati hain
/// aur poori app mein share hoti hain (permanent).
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiClient>(ApiClient(), permanent: true);
    Get.put<PbsPriceService>(
      PbsPriceService(Get.find<ApiClient>()),
      permanent: true,
    );
    Get.put<PriceRepository>(
      PriceRepository(Get.find<PbsPriceService>()),
      permanent: true,
    );
    Get.put<AreaRepository>(AreaRepository(), permanent: true);
  }
}