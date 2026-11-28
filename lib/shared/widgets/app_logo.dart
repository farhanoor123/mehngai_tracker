import 'package:flutter/material.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';

/// Mehngai Tracker logo (design jaisa): hara rounded square, safed tokri
/// aur upar jaati hui amber line + teer.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 84, this.dark = false});

  final double size;

  /// true ho to gehre hare background par halka (mint) square.
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _LogoPainter(dark: dark)),
    );
  }
}

class _LogoPainter extends CustomPainter {
  _LogoPainter({required this.dark});
  final bool dark;

  @override
  void paint(Canvas canvas, Size s) {
    // Design 96x96 ke canvas par bana hai, yahan scale kar rahe hain.
    canvas.scale(s.width / 96, s.height / 96);

    final Color bg = dark ? AppColors.mint : AppColors.green;
    final Color fg = dark ? AppColors.deepGreen : AppColors.white;

    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(0, 0, 96, 96), const Radius.circular(26)),
      Paint()..color = bg,
    );

    final fill = Paint()..color = fg;

    // Tokri ka neeche wala hissa
    final body = Path()
      ..moveTo(22, 56)
      ..lineTo(74, 56)
      ..lineTo(69, 76)
      ..arcToPoint(const Offset(63.2, 80.5), radius: const Radius.circular(6), clockwise: true)
      ..lineTo(32.8, 80.5)
      ..arcToPoint(const Offset(27, 76), radius: const Radius.circular(6), clockwise: true)
      ..close();
    canvas.drawPath(body, fill);

    // Tokri ka upar wala patta
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(18, 48, 60, 9), const Radius.circular(4.5)),
      fill,
    );

    // Tokri ki teen khari lakeerein
    final slats = Paint()
      ..color = bg
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    for (final x in const [40.0, 48.0, 56.0]) {
      canvas.drawLine(Offset(x, 62), Offset(x, 74), slats);
    }

    // Amber trend line + teer
    final trend = Paint()
      ..color = AppColors.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final line = Path()
      ..moveTo(22, 36)
      ..lineTo(36, 26)
      ..lineTo(48, 34)
      ..lineTo(70, 16);
    canvas.drawPath(line, trend);
    final head = Path()
      ..moveTo(60, 16)
      ..lineTo(70, 16)
      ..lineTo(70, 26);
    canvas.drawPath(head, trend);
  }

  @override
  bool shouldRepaint(covariant _LogoPainter old) => old.dark != dark;
}
