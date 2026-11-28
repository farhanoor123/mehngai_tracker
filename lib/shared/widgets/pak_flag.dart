import 'package:flutter/material.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';

/// Chhota Pakistan ka jhanda (22x16), +92 ke saath dikhane ke liye.
class PakFlag extends StatelessWidget {
  const PakFlag({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(width: 22, height: 16, child: CustomPaint(painter: _FlagPainter()));
  }
}

class _FlagPainter extends CustomPainter {
  const _FlagPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(0, 0, 22, 16), const Radius.circular(3)),
      Paint()..color = AppColors.green,
    );
    canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        0, 0, 6, 16,
        topLeft: const Radius.circular(3),
        bottomLeft: const Radius.circular(3),
      ),
      Paint()..color = AppColors.white,
    );
    canvas.drawCircle(const Offset(14, 8), 3.4, Paint()..color = AppColors.white);
    canvas.drawCircle(const Offset(15, 7.4), 2.8, Paint()..color = AppColors.green);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
