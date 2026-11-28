import 'package:get/get.dart';

import 'package:mehngai_tracker/app/routes/app_routes.dart';
import 'package:mehngai_tracker/core/utils/formatters.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/data/models/price_snapshot.dart';
import 'package:mehngai_tracker/data/repositories/price_repository.dart';

class WelcomeViewModel extends GetxController {
  WelcomeViewModel(this._repo);

  final PriceRepository _repo;

  /// true = English, false = Roman Urdu. (Abhi sirf toggle hai; poori app ki
  /// language Settings wale step mein judegi.)
  final RxBool isEnglish = true.obs;

  final Rxn<PriceSnapshot> snapshot = Rxn<PriceSnapshot>();

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    try {
      final res = await _repo.loadPrices();
      snapshot.value = res.snapshot;
    } catch (_) {
      // Splash pehle hi data la chuka hota hai; yahan fail hone par cards chhupe rehte hain.
    }
  }

  // ---- Cards ke liye data ----
  PriceItem? get sugar => snapshot.value?.byId('sugar');
  PriceItem? get eggs => snapshot.value?.byId('eggs');

  String get weekLabel {
    final s = snapshot.value;
    return s == null ? '' : 'PBS, ${Fmt.dayMonth(s.weekEnded)}';
  }

  /// "Chini pichle saal se Rs 39 sasti hai"
  String? get sugarBanner {
    final s = sugar;
    if (s == null) return null;
    final diff = (s.yearAgo - s.price).round();
    if (diff == 0) return 'Chini pichle saal jitni hi hai';
    return diff > 0
        ? 'Chini pichle saal se Rs $diff sasti hai'
        : 'Chini pichle saal se Rs ${diff.abs()} mehngi hai';
  }

  void setEnglish(bool value) => isEnglish.value = value;

  void next() => Get.toNamed(Routes.login);

  /// Skip bhi Login par jata hai (Login ke baad Area aati hai).
  void skip() => Get.toNamed(Routes.login);
}