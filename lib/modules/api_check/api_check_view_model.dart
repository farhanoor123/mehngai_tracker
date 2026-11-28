import 'package:get/get.dart';

import 'package:mehngai_tracker/data/repositories/price_repository.dart';

class ApiCheckViewModel extends GetxController {
  ApiCheckViewModel(this._repo);

  final PriceRepository _repo;

  final RxBool isLoading = true.obs;
  final Rxn<PriceResult> result = Rxn<PriceResult>();
  final RxnString error = RxnString();

  @override
  void onReady() {
    super.onReady();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    error.value = null;
    try {
      result.value = await _repo.loadPrices(refresh: true);
    } catch (e) {
      error.value = 'Rate load nahi ho sake: $e';
    } finally {
      isLoading.value = false;
    }
  }

  String get sourceLabel {
    switch (result.value?.source) {
      case DataSource.remote:
        return 'LIVE  •  REST API se';
      case DataSource.cache:
        return 'CACHE  •  pichli dafa ka saved data';
      case DataSource.bundled:
        return 'BUNDLED  •  app ke andar ka data';
      case null:
        return '';
    }
  }
}
