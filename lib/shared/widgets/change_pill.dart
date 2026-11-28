import 'package:flutter/material.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';
import 'package:mehngai_tracker/app/theme/app_theme.dart';
import 'package:mehngai_tracker/core/utils/formatters.dart';

/// Chhota pill: "↓ 0.3%" (hara = sasta hua) ya "↑ 1.7%" (narangi = mehnga hua).
class ChangePill extends StatelessWidget {
  const ChangePill({super.key, required this.pct, this.size = 12});

  final double pct;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bool up = pct > 0.05;
    final bool down = pct < -0.05;
    final Color bg = up
        ? AppColors.upBg
        : down
            ? AppColors.softGreen
            : AppColors.divider;
    final Color fg = up
        ? AppColors.upText
        : down
            ? AppColors.downText
            : AppColors.muted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        Fmt.pct(pct),
        style: AppText.body(size: size, weight: FontWeight.w700, color: fg),
      ),
    );
  }
}
