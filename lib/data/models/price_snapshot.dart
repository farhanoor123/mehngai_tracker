import 'package:mehngai_tracker/data/models/price_item.dart';

/// Ek hafte ki poori report: source, tareekh aur saari items.
class PriceSnapshot {
  const PriceSnapshot({
    required this.source,
    required this.reportUrl,
    required this.coverage,
    required this.weekEnded,
    required this.items,
  });

  final String source;
  final String reportUrl;
  final String coverage;
  final DateTime weekEnded;
  final List<PriceItem> items;

  PriceItem? byId(String id) {
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }

  factory PriceSnapshot.fromJson(Map<String, dynamic> j) {
    final rawItems = (j['items'] as List<dynamic>).cast<Map<String, dynamic>>();
    return PriceSnapshot(
      source: (j['source'] as String?) ?? 'PBS',
      reportUrl: (j['report_url'] as String?) ?? '',
      coverage: (j['coverage'] as String?) ?? '',
      weekEnded: DateTime.parse(j['week_ended'] as String),
      items: rawItems.map(PriceItem.fromJson).toList(growable: false),
    );
  }
}
