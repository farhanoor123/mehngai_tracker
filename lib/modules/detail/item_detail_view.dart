import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/coming_soon.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';
import 'package:mehngai_tracker/modules/add_rate/add_rate_view.dart';
import 'package:mehngai_tracker/modules/compare/year_compare_view.dart';

const _ink = Color(0xFF12201B);
const _muted = Color(0xFF5F6B65);
const _border = Color(0xFFE9E6DA);
const _green = Color(0xFF0B6B4F);
const _upBg = Color(0xFFFBE6DA);
const _upFg = Color(0xFFB8410A);
const _downBg = Color(0xFFDDEFE6);

TextStyle _t(double size,
        {Color color = _ink, FontWeight w = FontWeight.w400}) =>
    AppText.body(size: size, color: color).copyWith(fontWeight: w);

String _rs(num v) {
  final s = v.round().abs().toString();
  final c = s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  return 'Rs $c';
}

/// Ek cheez ki detail: rate, muqabla chart, per kg, dukano ke rate.
class ItemDetailView extends StatelessWidget {
  const ItemDetailView({
    super.key,
    required this.item,
    this.allItems = const [],
  });

  final PriceItem item;

  /// "Pichle saal se" chip aur "Rate add karein" (Badlein) isi list se chalte hain.
  final List<PriceItem> allItems;

  static const _tones = <String, (Color, Color)>{
    'mint': (Color(0xFFDDEFE6), Color(0xFF0A3D2E)),
    'sand': (Color(0xFFFDEFD0), Color(0xFF6B3F00)),
    'amber': (Color(0xFFFDEFD0), Color(0xFF6B3F00)),
    'peach': (Color(0xFFFBE6DA), Color(0xFF8A3A12)),
    'coral': (Color(0xFFFBE6DA), Color(0xFF8A3A12)),
    'lime': (Color(0xFFE8F1D8), Color(0xFF3E5A12)),
    'blue': (Color(0xFFE5EBF8), Color(0xFF1F3A7A)),
    'sky': (Color(0xFFE5EBF8), Color(0xFF1F3A7A)),
    'plum': (Color(0xFFF3E1EA), Color(0xFF5E1F3F)),
    'pink': (Color(0xFFF3E1EA), Color(0xFF5E1F3F)),
  };

  /// "20 kg thaila" -> 20. Agar unit mein kg/litre ka number na ho to null.
  double? get _amount {
    final m = RegExp(r'(\d+(?:\.\d+)?)\s*(kg|litre|ltr)', caseSensitive: false)
        .firstMatch(item.unit);
    final v = m == null ? null : double.tryParse(m.group(1)!);
    return (v != null && v > 1) ? v : null;
  }

  void _openAddRate() {
    Get.to(() => AddRateView(
          item: item,
          allItems: allItems.isEmpty ? [item] : allItems,
        ));
  }

  @override
  Widget build(BuildContext context) {
    final tone = _tones[item.tone] ?? _tones['mint']!;
    final week = item.weekChangePct;
    final yearUp = item.yearChangePct > 0;
    final diff = item.price - item.yearAgo;
    final weekDiff = item.price - item.prevWeek;

    return Scaffold(
      backgroundColor: AppColors.ground,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // Top bar
            Row(
              children: [
                _RoundBtn(icon: Icons.arrow_back_rounded, onTap: Get.back),
                const SizedBox(width: 8),
                Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F2EC),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text('PBS · hafta 17 Sep 2026',
                            style: _t(13, color: _green, w: FontWeight.w700)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _RoundBtn(
                  icon: Icons.bookmark_border_rounded,
                  onTap: () => ComingSoon.show('Bookmark'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Naam
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tone.$1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(item.badge,
                      style: _t(18, color: tone.$2, w: FontWeight.w700)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.shortName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.heading(size: 26, color: _ink)),
                      const SizedBox(height: 2),
                      Text('${item.subtitle} · 17 shehron ka average',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: _t(14, color: _muted)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Average rate
            Text('Average rate', style: _t(14, color: _muted)),
            const SizedBox(height: 2),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: FittedBox(
                    alignment: Alignment.centerLeft,
                    fit: BoxFit.scaleDown,
                    child: Text(_rs(item.price),
                        style: AppText.heading(size: 44, color: _ink)),
                  ),
                ),
                const SizedBox(width: 8),
                _WeekPill(pct: week),
              ],
            ),
            const SizedBox(height: 16),

            // Rate ka muqabla (3 bars)
            _CompareCard(
              item: item,
              onYearTap: allItems.isEmpty
                  ? null
                  : () => Get.to(() => YearCompareView(items: allItems)),
            ),
            const SizedBox(height: 10),

            // Per kg + farq
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: _amount != null
                        ? 'Per kg (andaza)'
                        : 'Pichle hafte se farq',
                    value: _amount != null
                        ? _rs(item.price / _amount!)
                        : '${weekDiff >= 0 ? '+' : '−'} ${_rs(weekDiff)}',
                    valueColor: _ink,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatCard(
                    label: 'Pichle saal se farq',
                    value: '${diff >= 0 ? '+' : '−'} ${_rs(diff)}',
                    valueColor: yearUp ? _upFg : _green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // Dukano ke rate
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Dukano ke rate', style: _t(18, w: FontWeight.w700)),
                Text('Gulshan-e-Iqbal',
                    style: _t(13.5, color: _muted, w: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 10),
            _EmptyShops(onAdd: _openAddRate),
          ],
        ),
      ),

      // Neeche ke 2 buttons
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.ground,
          border: Border(top: BorderSide(color: _border)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => ComingSoon.show('Alert'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _green,
                    side: const BorderSide(color: _green),
                    minimumSize: const Size.fromHeight(56),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.notifications_none_rounded, size: 20),
                        const SizedBox(width: 8),
                        Text('Alert lagayein',
                            style: _t(16, color: _green, w: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: _openAddRate,
                  style: FilledButton.styleFrom(
                    backgroundColor: _green,
                    minimumSize: const Size.fromHeight(56),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18)),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.add_rounded,
                            size: 22, color: Colors.white),
                        const SizedBox(width: 8),
                        Text('Rate add karein',
                            style: _t(16,
                                color: Colors.white, w: FontWeight.w700)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundBtn extends StatelessWidget {
  const _RoundBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, color: _ink, size: 24),
        ),
      ),
    );
  }
}

class _WeekPill extends StatelessWidget {
  const _WeekPill({required this.pct});
  final double pct;

  @override
  Widget build(BuildContext context) {
    final up = pct > 0.05;
    final down = pct < -0.05;
    final bg = up ? _upBg : down ? _downBg : const Color(0xFFECEAE0);
    final fg = up ? _upFg : down ? _green : _muted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (up || down) ...[
            Icon(up ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                size: 16, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            (up || down)
                ? '${pct.abs().toStringAsFixed(1)}% is hafte'
                : 'Koi farq nahi',
            style: _t(14.5, color: fg, w: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _CompareCard extends StatelessWidget {
  const _CompareCard({required this.item, this.onYearTap});
  final PriceItem item;
  final VoidCallback? onYearTap;

  @override
  Widget build(BuildContext context) {
    final values = [item.yearAgo, item.prevWeek, item.price];
    const labels = ['18 Sep 2025', '10 Sep 2026', '17 Sep 2026'];
    const colors = [Color(0xFFC9D1CB), Color(0xFF82B5A2), _green];
    final maxV = values.reduce((a, b) => a > b ? a : b);
    const chartH = 120.0;

    final yearPct = item.yearChangePct;
    final yearUp = yearPct > 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text('Rate ka muqabla',
                    overflow: TextOverflow.ellipsis,
                    style: _t(16, w: FontWeight.w700)),
              ),
              const SizedBox(width: 8),
              InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: onYearTap,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: yearUp ? _upBg : _downBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Pichle saal se ${yearUp ? '+' : '−'}${yearPct.abs().toStringAsFixed(0)}%',
                    style: _t(13,
                        color: yearUp ? _upFg : _green, w: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        values[i].round().toString().replaceAllMapped(
                            RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ','),
                        style: _t(15, w: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: (maxV == 0 ? 0.0 : values[i] / maxV) * chartH,
                        decoration: BoxDecoration(
                          color: colors[i],
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(height: 8),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          labels[i],
                          style: _t(12.5,
                              color: i == 2 ? _ink : _muted,
                              w: i == 2 ? FontWeight.w700 : FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
  });
  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _t(13, color: _muted)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value,
                style: AppText.heading(size: 20, color: valueColor)),
          ),
        ],
      ),
    );
  }
}

class _EmptyShops extends StatelessWidget {
  const _EmptyShops({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onAdd,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFCFCBBE)),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFE6F2EC),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.storefront_outlined, color: _green),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Is area ka abhi koi rate nahi',
                      style: _t(15.5, w: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text('Pehla rate aap add karein, aur +10 points payein.',
                      style: _t(13.5, color: _muted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}