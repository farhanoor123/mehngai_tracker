import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/coming_soon.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';

const _ink = Color(0xFF12201B);
const _muted = Color(0xFF5F6B65);
const _border = Color(0xFFE9E6DA);
const _green = Color(0xFF0B6B4F);
const _orange = Color(0xFFB8410A);
const _amber = Color(0xFFF4A62A);

TextStyle _t(double size,
        {Color color = _ink, FontWeight w = FontWeight.w400}) =>
    AppText.body(size: size, color: color).copyWith(fontWeight: w);

String _rs(num v) {
  final s = v.round().abs().toString();
  final c = s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  return 'Rs $c';
}

String _pct(double v) =>
    '${v >= 0 ? '+' : '−'}${v.abs().toStringAsFixed(0)}%';

/// Pichle saal se muqabla: kaun si cheez kitni mehngi ya sasti hui.
class YearCompareView extends StatelessWidget {
  const YearCompareView({super.key, required this.items});

  final List<PriceItem> items;

  @override
  Widget build(BuildContext context) {
    // Sab se zyada mehngi se sab se zyada sasti tak.
    final sorted = [...items]
      ..sort((a, b) => b.yearChangePct.compareTo(a.yearChangePct));
    final rows = sorted.take(10).toList();
    final top = rows.isEmpty ? null : rows.first;
    final maxAbs = rows.isEmpty
        ? 1.0
        : rows
            .map((e) => e.yearChangePct.abs())
            .reduce((a, b) => a > b ? a : b)
            .clamp(1.0, double.infinity);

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
                Material(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: _border),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: Get.back,
                    child: const SizedBox(
                      width: 48,
                      height: 48,
                      child: Icon(Icons.arrow_back_rounded, color: _ink),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Text('Pichle saal se muqabla',
                      style: _t(19, w: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              '18 Sep 2025 se 17 Sep 2026 tak, 17 shehron ka average (PBS)',
              style: _t(14.5, color: _muted),
            ),
            const SizedBox(height: 14),

            // Hero card
            if (top != null) _Hero(item: top),
            const SizedBox(height: 18),

            // Sasta hua / Mehnga hua
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('←  SASTA HUA',
                      style: _t(12.5, color: _green, w: FontWeight.w800)
                          .copyWith(letterSpacing: 1)),
                  Text('MEHNGA HUA  →',
                      style: _t(12.5, color: _orange, w: FontWeight.w800)
                          .copyWith(letterSpacing: 1)),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Chart
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < rows.length; i++) ...[
                    if (i > 0) const Divider(height: 1, color: _border),
                    _BarRow(item: rows[i], maxAbs: maxAbs),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Pichle saal ke muqable mein jo cheezein sasti hui, woh hare rang '
              'mein hain. Dukan-wise muqabla community ke rate aane par yahin '
              'shamil hoga.',
              style: _t(13.5, color: _muted).copyWith(height: 1.4),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.ground,
          border: Border(top: BorderSide(color: _border)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: SafeArea(
          top: false,
          child: FilledButton.icon(
            onPressed: () => ComingSoon.show('WhatsApp share'),
            icon: const Icon(Icons.ios_share_rounded, size: 22),
            label: Text('WhatsApp par share karein',
                style: _t(17, color: Colors.white, w: FontWeight.w700)),
            style: FilledButton.styleFrom(
              backgroundColor: _green,
              minimumSize: const Size.fromHeight(58),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.item});
  final PriceItem item;

  @override
  Widget build(BuildContext context) {
    final up = item.yearChangePct > 0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _amber,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: _ink,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              _pct(item.yearChangePct),
              style: AppText.heading(size: 20, color: _amber),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  up
                      ? '${item.shortName} sab se zyada mehngi hui'
                      : '${item.shortName} sab se kam sasti hui',
                  style: _t(18, w: FontWeight.w800).copyWith(height: 1.2),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_rs(item.yearAgo)} se ${_rs(item.price)} · ${item.unit}',
                  style: _t(14, w: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Beech ki line se dayen = mehnga (narangi), bayen = sasta (hara).
class _BarRow extends StatelessWidget {
  const _BarRow({required this.item, required this.maxAbs});
  final PriceItem item;
  final double maxAbs;

  @override
  Widget build(BuildContext context) {
    final v = item.yearChangePct;
    final up = v >= 0;
    final color = up ? _orange : _green;

    return SizedBox(
      height: 56,
      child: Row(
        children: [
          SizedBox(
            width: 84,
            child: Text(
              item.shortName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _t(15.5, w: FontWeight.w700),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final half = c.maxWidth / 2;
                final w = ((v.abs() / maxAbs) * (half - 4)).clamp(8.0, half);
                return SizedBox(
                  height: 28,
                  child: Stack(
                    children: [
                      Positioned(
                        left: half,
                        top: 0,
                        bottom: 0,
                        child: Container(width: 1, color: const Color(0xFFD5D2C6)),
                      ),
                      Positioned(
                        left: up ? half : half - w,
                        top: 2,
                        bottom: 2,
                        child: Container(
                          width: w,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.horizontal(
                              left: up ? Radius.zero : const Radius.circular(14),
                              right: up ? const Radius.circular(14) : Radius.zero,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: 58,
            child: Text(
              _pct(v),
              textAlign: TextAlign.right,
              style: _t(15, color: color, w: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}