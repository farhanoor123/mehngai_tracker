import 'package:mehngai_tracker/data/models/price_snapshot.dart';

/// Mahine ke rashan basket ka hisaab: abhi, pichle hafte aur pichle saal ka total.
class BasketSummary {
  const BasketSummary({
    required this.total,
    required this.prevTotal,
    required this.yearAgoTotal,
  });

  final double total;
  final double prevTotal;
  final double yearAgoTotal;

  /// Musbat ho to basket pichle hafte se sasta hua.
  double get weekDiff => prevTotal - total;

  double get weekChangePct =>
      prevTotal == 0 ? 0 : (total - prevTotal) / prevTotal * 100;

  double get yearChangePct =>
      yearAgoTotal == 0 ? 0 : (total - yearAgoTotal) / yearAgoTotal * 100;
}

/// Ek ghar ka mahana rashan. Miqdar item ki apni unit mein hai
/// (jaise atta = 20 kg ke thaile, doodh = litre, anda = darjan).
abstract final class RashanBasket {
  static const Map<String, double> monthly = {
    'wheat_flour': 1,
    'sugar': 4,
    'milk': 30,
    'eggs': 2,
    'onion': 4,
    'tomato': 3,
    'potato': 4,
    'ghee': 2,
    'rice_irri': 4,
    'pulse_gram': 1,
    'pulse_masoor': 1,
    'chicken': 4,
    'cooking_oil': 1,
  };

  static BasketSummary compute(PriceSnapshot snapshot) {
    double total = 0;
    double prev = 0;
    double year = 0;
    for (final entry in monthly.entries) {
      final item = snapshot.byId(entry.key);
      if (item == null) continue;
      total += item.price * entry.value;
      prev += item.prevWeek * entry.value;
      year += item.yearAgo * entry.value;
    }
    return BasketSummary(total: total, prevTotal: prev, yearAgoTotal: year);
  }
}