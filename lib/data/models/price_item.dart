/// Model: ek cheez (jaise Atta) ka rate. Sirf data, koi UI nahi.
class PriceItem {
  const PriceItem({
    required this.id,
    required this.name,
    required this.badge,
    required this.tone,
    required this.category,
    required this.unit,
    required this.price,
    required this.prevWeek,
    required this.yearAgo,
  });

  final String id;
  final String name;
  final String badge;
  final String tone;
  final String category;
  final String unit;
  final double price;
  final double prevWeek;
  final double yearAgo;

  factory PriceItem.fromJson(Map<String, dynamic> j) => PriceItem(
        id: j['id'] as String,
        name: j['name'] as String,
        badge: (j['badge'] as String?) ?? (j['name'] as String).substring(0, 2),
        tone: (j['tone'] as String?) ?? 'mint',
        category: j['category'] as String,
        unit: j['unit'] as String,
        price: (j['price'] as num).toDouble(),
        prevWeek: (j['prev_week'] as num).toDouble(),
        yearAgo: (j['year_ago'] as num).toDouble(),
      );

  /// "Anda (farm)" -> "Anda"
  String get shortName {
    final i = name.indexOf(' (');
    return i < 0 ? name : name.substring(0, i);
  }

  /// "Anda (farm)" + "1 darjan" -> "1 darjan, farm"
  String get subtitle {
    final i = name.indexOf(' (');
    if (i < 0 || !name.endsWith(')')) return unit;
    final inner = name.substring(i + 2, name.length - 1);
    return '$unit, $inner';
  }

  /// Pichle hafte se % farq.
  double get weekChangePct =>
      prevWeek == 0 ? 0 : (price - prevWeek) / prevWeek * 100;

  /// Pichle saal se % farq.
  double get yearChangePct =>
      yearAgo == 0 ? 0 : (price - yearAgo) / yearAgo * 100;

  bool get isUp => weekChangePct > 0.05;
  bool get isDown => weekChangePct < -0.05;
}