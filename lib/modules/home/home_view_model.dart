import 'package:get/get.dart';

import 'package:mehngai_tracker/app/routes/app_routes.dart';
import 'package:mehngai_tracker/core/utils/coming_soon.dart';
import 'package:mehngai_tracker/data/models/basket_summary.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/data/models/price_snapshot.dart';
import 'package:mehngai_tracker/data/repositories/area_repository.dart';
import 'package:mehngai_tracker/data/repositories/price_repository.dart';
import 'package:mehngai_tracker/modules/detail/item_detail_view.dart';
import 'package:mehngai_tracker/modules/features/features.dart';
import 'package:mehngai_tracker/modules/main/main_view_model.dart';

class HomeViewModel extends GetxController {
  HomeViewModel(this._prices, this._areas);

  final PriceRepository _prices;
  final AreaRepository _areas;

  /// Home par jo teen cheezein dikhti hain.
  static const List<String> _homeItemIds = ['wheat_flour', 'eggs', 'onion'];

  final RxBool isLoading = true.obs;
  final RxnString error = RxnString();
  final Rxn<PriceSnapshot> snapshot = Rxn<PriceSnapshot>();
  final Rxn<BasketSummary> basket = Rxn<BasketSummary>();
  final RxString areaLabel = ''.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load({bool refresh = false}) async {
    if (snapshot.value == null) isLoading.value = true;
    error.value = null;
    try {
      await _areas.loadSelected();
      areaLabel.value = '${_areas.selectedArea}, ${_areas.selectedCity}';
      final res = await _prices.loadPrices(refresh: refresh);
      snapshot.value = res.snapshot;
      basket.value = RashanBasket.compute(res.snapshot);
    } catch (e) {
      error.value = 'Rate load nahi ho sake: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Home par dikhne wali 3 cheezein.
  List<PriceItem> get homeItems {
    final s = snapshot.value;
    if (s == null) return const [];
    return [
      for (final id in _homeItemIds)
        if (s.byId(id) != null) s.byId(id)!,
    ];
  }

  /// PBS ki saari cheezein (Rate add karein ka "Badlein" aur muqabla isi se chalte hain).
  List<PriceItem> get allItems {
    final s = snapshot.value;
    if (s == null) return const [];
    return s.items; // <- price_snapshot.dart mein list ka naam alag ho to wohi likhein
  }

  void changeArea() => Get.toNamed(Routes.area);

  void openSearch() => Get.find<MainViewModel>().setTab(1);

  void openAlerts() => Get.find<MainViewModel>().setTab(2);

  /// Item par tap: detail screen khulti hai.
  void onItemTap(PriceItem item) =>
      Get.to(() => ItemDetailView(item: item, allItems: allItems));

  /// Tile par tap: Hafta, Petrol, Budget, Verify ki asli screens kholta hai.
  void onTile(String name) {
    final n = name.toLowerCase();
    if (n.contains('hafta')) {
      Get.to(() => const HaftaScreen());
    } else if (n.contains('petrol')) {
      Get.to(() => const PetrolScreen());
    } else if (n.contains('budget')) {
      Get.to(() => const BudgetScreen());
    } else if (n.contains('verify')) {
      Get.to(() => const VerifyScreen());
    } else {
      ComingSoon.show(name);
    }
  }
}