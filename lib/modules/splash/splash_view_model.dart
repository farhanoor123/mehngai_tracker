import 'package:get/get.dart';

import 'package:mehngai_tracker/app/routes/app_routes.dart';
import 'package:mehngai_tracker/data/repositories/price_repository.dart';

/// ViewModel: splash par kya hona chahiye (logic) yahan hai, UI mein nahi.
class SplashViewModel extends GetxController {
  SplashViewModel(this._repo);

  final PriceRepository _repo;

  @override
  void onReady() {
    super.onReady();
    _start();
  }

  Future<void> _start() async {
    // Kam az kam 2 second splash dikhao, aur usi dauran rate bhi load kar lo.
    await Future.wait<void>([
      Future<void>.delayed(const Duration(milliseconds: 2000)),
      _repo.loadPrices().then((_) {}).catchError((Object _) {}),
    ]);
    Get.offAllNamed(Routes.welcome);
  }
}
