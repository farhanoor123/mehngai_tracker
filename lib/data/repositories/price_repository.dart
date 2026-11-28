import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mehngai_tracker/data/models/price_snapshot.dart';
import 'package:mehngai_tracker/data/services/pbs_price_service.dart';

/// Data kahan se aaya?
enum DataSource { remote, cache, bundled }

class PriceResult {
  const PriceResult(this.snapshot, this.source);
  final PriceSnapshot snapshot;
  final DataSource source;
}

/// Repository: 1) internet (REST)  2) phone ka cache  3) app ke andar rakha data.
/// ViewModel ko bas "rate do" kehna hota hai, data kahan se aata hai usay parwah nahi.
class PriceRepository {
  PriceRepository(this._service);

  final PbsPriceService _service;

  static const String _cacheKey = 'pbs_latest_cache_v1';
  static const String _bundledPath = 'assets/data/pbs_latest.json';

  PriceResult? _memory;

  /// [refresh] false ho to jo data pehle load ho chuka hai wahi wapas milta hai.
  Future<PriceResult> loadPrices({bool refresh = false}) async {
    if (!refresh && _memory != null) return _memory!;
    final result = await _fetch();
    _memory = result;
    return result;
  }

  Future<PriceResult> _fetch() async {
    final prefs = await SharedPreferences.getInstance();

    // 1) Live REST API
    try {
      final json = await _service.fetchLatest();
      final snapshot = PriceSnapshot.fromJson(json);
      await prefs.setString(_cacheKey, jsonEncode(json));
      return PriceResult(snapshot, DataSource.remote);
    } catch (_) {
      // aage cache try karte hain
    }

    // 2) Pichli dafa ka saved data
    try {
      final cached = prefs.getString(_cacheKey);
      if (cached != null) {
        final json = jsonDecode(cached) as Map<String, dynamic>;
        return PriceResult(PriceSnapshot.fromJson(json), DataSource.cache);
      }
    } catch (_) {
      // aage bundled
    }

    // 3) App ke saath aaya hua data
    final raw = await rootBundle.loadString(_bundledPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return PriceResult(PriceSnapshot.fromJson(json), DataSource.bundled);
  }
}
