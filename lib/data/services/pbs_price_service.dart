import 'package:mehngai_tracker/core/config/api_config.dart';
import 'package:mehngai_tracker/core/network/api_client.dart';

/// Service: sirf REST API se baat karti hai (GET). Faisla Repository karta hai.
class PbsPriceService {
  PbsPriceService(this._api);

  final ApiClient _api;

  Future<Map<String, dynamic>> fetchLatest() =>
      _api.getJson(ApiConfig.latestPricesUrl);
}
