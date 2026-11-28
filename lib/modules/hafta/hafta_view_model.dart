import 'package:get/get.dart';

import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/modules/detail/item_detail_view.dart';
import 'package:mehngai_tracker/modules/home/home_view_model.dart';

/// Hafta (Movers): is hafte kya mehnga hua aur kya sasta.
class HaftaViewModel extends GetxController {
  /// Home ka data dobara load nahi karte, wahi use karte hain.
  final HomeViewModel _home = Get.find<HomeViewModel>();

  /// 0 = Mehnge hue, 1 = Sasti hui
  final RxInt tab = 0.obs;

  List<PriceItem> get _all => _home.allItems;

  /// Sab se zyada mehnge hue (bade farq se chhote ki taraf).
  List<PriceItem> get risers {
    final list = _all.where((i) => i.isUp).toList()
      ..sort((a, b) => b.weekChangePct.compareTo(a.weekChangePct));
    return list;
  }

  /// Sab se zyada sasti hui (bade girawat se chhoti ki taraf).
  List<PriceItem> get fallers {
    final list = _all.where((i) => i.isDown).toList()
      ..sort((a, b) => a.weekChangePct.compareTo(b.weekChangePct));
    return list;
  }

  /// Jo tab chuna hai, uski list.
  List<PriceItem> get visible => tab.value == 0 ? risers : fallers;

  /// Hafte ka aakhri din (PBS ki report ka).
  DateTime? get weekEnded => _home.snapshot.value?.weekEnded;

  void setTab(int index) => tab.value = index;

  void onItemTap(PriceItem item) =>
      Get.to(() => ItemDetailView(item: item, allItems: _all));
}