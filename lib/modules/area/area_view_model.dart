import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/routes/app_routes.dart';
import 'package:mehngai_tracker/data/models/area.dart';
import 'package:mehngai_tracker/data/repositories/area_repository.dart';

class AreaViewModel extends GetxController {
  AreaViewModel(this._repo);

  final AreaRepository _repo;

  final RxString city = 'Karachi'.obs;
  final RxString area = 'Gulshan-e-Iqbal'.obs;
  final RxString query = ''.obs;
  final TextEditingController searchController = TextEditingController();

  List<City> get cities => AreaRepository.cities;

  City get currentCity =>
      cities.firstWhere((c) => c.name == city.value, orElse: () => cities.first);

  /// Search box ke hisaab se filter ki hui areas ki list.
  List<Area> get visibleAreas {
    final q = query.value.trim().toLowerCase();
    final all = currentCity.areas;
    if (q.isEmpty) return all;
    return all
        .where((a) =>
            a.name.toLowerCase().contains(q) ||
            (a.note ?? '').toLowerCase().contains(q))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    _restore();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> _restore() async {
    final saved = await _repo.loadSelected();
    if (saved != null) {
      city.value = saved.$1;
      area.value = saved.$2;
    }
  }

  void selectCity(String name) {
    city.value = name;
    area.value = currentCity.areas.first.name;
    searchController.clear();
    query.value = '';
  }

  void selectArea(String name) => area.value = name;

  void onSearchChanged(String value) => query.value = value;

  void useMyLocation() {
    Get.snackbar(
      'Jald aa raha hai',
      'GPS se area dhoondna baad ke step mein judega. Abhi list se chunein.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  /// Area save karke Home par. offAll isliye ke wapas dabane par Area dobara na khule.
  Future<void> confirm() async {
    await _repo.saveSelected(city.value, area.value);
    Get.offAllNamed(Routes.main);
  }
}