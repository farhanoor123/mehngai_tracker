import 'package:intl/intl.dart';

abstract final class Fmt {
  static final NumberFormat _whole = NumberFormat('#,##0');
  static final NumberFormat _two = NumberFormat('#,##0.00');
  static final DateFormat _dayMonth = DateFormat('d MMM');

  /// 2686.59 -> "Rs 2,687"   |   6.45 -> "Rs 6.45"
  static String rs(double v) {
    if (v < 10) return 'Rs ${_two.format(v)}';
    return 'Rs ${_whole.format(v.round())}';
  }

  /// -0.28 -> "↓ 0.3%"   |   1.7 -> "↑ 1.7%"   |   0 -> "0.0%"
  static String pct(double v) {
    if (v.abs() < 0.05) return '0.0%';
    final arrow = v > 0 ? '↑' : '↓';
    return '$arrow ${v.abs().toStringAsFixed(1)}%';
  }

  static String dayMonth(DateTime d) => _dayMonth.format(d);
}
