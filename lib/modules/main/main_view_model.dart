import 'package:get/get.dart';

import 'package:mehngai_tracker/modules/add_rate/add_rate_view.dart';
import 'package:mehngai_tracker/modules/home/home_view_model.dart';

/// Neeche ke bar ka tab (0 Home, 1 Search, 2 Alerts, 3 Profile) aur "+" button.
class MainViewModel extends GetxController {
  final RxInt tab = 0.obs;

  void setTab(int index) => tab.value = index;

  /// Neeche ke hare "+" button: Rate add karein screen.
  void onAdd() {
    final items = Get.find<HomeViewModel>().allItems;
    if (items.isEmpty) return;
    Get.to(() => AddRateView(item: items.first, allItems: items));
  }
}