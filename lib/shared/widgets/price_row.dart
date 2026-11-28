import 'package:flutter/material.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/data/models/price_item.dart';

/// Rate ki ek row: badge, naam + unit, qeemat aur hafte ka farq (pill).
///
/// - Home screen par card style (white, border, rounded): `PriceRow(item: i)`
/// - Search/grouped list mein `flat: true`, taake sirf row dikhe aur
///   divider parent lagaye.
/// - Search mein `highlight: 'daal'` do to naam ka matching hissa bold hoga.
class PriceRow extends StatelessWidget {
  const PriceRow({
    super.key,
    required this.item,
    this.onTap,
    this.flat = false,
    this.highlight,
  });

  final PriceItem item;
  final VoidCallback? onTap;
  final bool flat;
  final String? highlight;

  // Palette (design file se)
  static const _ink = Color(0xFF12201B);
  static const _muted = Color(0xFF5F6B65);
  static const _border = Color(0xFFE9E6DA);

  // Badge ke rang: (background, text)
  static const Map<String, (Color, Color)> _tones = {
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

  static String _rs(double v) {
    final s = v.round().toString();
    final withCommas =
        s.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
    return 'Rs $withCommas';
  }

  @override
  Widget build(BuildContext context) {
    final tone = _tones[item.tone] ?? _tones['mint']!;

    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          _Badge(text: item.badge, bg: tone.$1, fg: tone.$2),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _NameText(name: item.shortName, highlight: highlight),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(size: 13, weight: FontWeight.w400)
                      .copyWith(color: _muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _rs(item.price),
                style: AppText.body(size: 17, weight: FontWeight.w700)
                    .copyWith(color: _ink),
              ),
              const SizedBox(height: 4),
              _ChangePill(item: item),
            ],
          ),
        ],
      ),
    );

    final semanticsLabel =
        '${item.shortName}, ${item.subtitle}, ${_rs(item.price)}, '
        '${item.isUp ? 'mehnga hua' : item.isDown ? 'sasta hua' : 'koi farq nahi'} '
        '${item.weekChangePct.abs().toStringAsFixed(1)} percent';

    if (flat) {
      return Semantics(
        button: onTap != null,
        label: semanticsLabel,
        excludeSemantics: true,
        child: InkWell(onTap: onTap, child: row),
      );
    }

    return Semantics(
      button: onTap != null,
      label: semanticsLabel,
      excludeSemantics: true,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: _border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: onTap, child: row),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.bg, required this.fg});

  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: AppText.body(size: 15, weight: FontWeight.w700)
            .copyWith(color: fg),
      ),
    );
  }
}

/// Naam: agar `highlight` match kare to wo hissa bold, baqi normal.
class _NameText extends StatelessWidget {
  const _NameText({required this.name, this.highlight});

  final String name;
  final String? highlight;

  @override
  Widget build(BuildContext context) {
    final base = AppText.body(size: 16, weight: FontWeight.w400)
        .copyWith(color: PriceRow._ink);
    final bold = base.copyWith(fontWeight: FontWeight.w700);

    final q = highlight?.trim().toLowerCase() ?? '';
    final start = q.isEmpty ? -1 : name.toLowerCase().indexOf(q);

    if (start < 0) {
      return Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: bold.copyWith(fontWeight: FontWeight.w600),
      );
    }

    final end = start + q.length;
    return Text.rich(
      TextSpan(children: [
        if (start > 0) TextSpan(text: name.substring(0, start), style: base),
        TextSpan(text: name.substring(start, end), style: bold),
        if (end < name.length)
          TextSpan(text: name.substring(end), style: base),
      ]),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// Hafte ka farq: arrow + lafz + rang, taake sirf rang par bharosa na ho.
/// Hara = sasta, narangi/laal = mehnga, grey = koi farq nahi.
class _ChangePill extends StatelessWidget {
  const _ChangePill({required this.item});

  final PriceItem item;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    final IconData? icon;
    final String label;

    if (item.isUp) {
      bg = const Color(0xFFFBE6DA);
      fg = const Color(0xFFB8410A);
      icon = Icons.arrow_upward_rounded;
      label = '${item.weekChangePct.abs().toStringAsFixed(1)}%';
    } else if (item.isDown) {
      bg = const Color(0xFFDDEFE6);
      fg = const Color(0xFF0B6B4F);
      icon = Icons.arrow_downward_rounded;
      label = '${item.weekChangePct.abs().toStringAsFixed(1)}%';
    } else {
      bg = const Color(0xFFECEAE0);
      fg = const Color(0xFF5F6B65);
      icon = null;
      label = '— 0%';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 2),
          ],
          Text(
            label,
            style: AppText.body(size: 12.5, weight: FontWeight.w700)
                .copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}