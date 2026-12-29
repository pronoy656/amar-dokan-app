import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

/// Amar Dokan logo: shop awning over an open khata, tick badge bottom-right,
/// matching the website logo and the design mockups.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.emerald,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: CustomPaint(size: Size(size, size), painter: _LogoPainter()),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final awningTop = h * 0.24;
    final awningLeft = w * 0.22;
    final awningWidth = w * 0.56;
    const scallops = 5;
    final scallopW = awningWidth / scallops;
    for (var i = 0; i < scallops; i++) {
      final paint = Paint()..color = i.isEven ? Colors.white : AppColors.yellow;
      final x = awningLeft + scallopW * i;
      canvas.drawRect(Rect.fromLTWH(x, awningTop, scallopW, h * 0.07), paint);
      canvas.drawCircle(
          Offset(x + scallopW / 2, awningTop + h * 0.07), scallopW / 2, paint);
    }
    final khata = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.26, h * 0.42, w * 0.48, h * 0.30),
      Radius.circular(w * 0.05),
    );
    canvas.drawRRect(khata, Paint()..color = Colors.white);
    final linePaint = Paint()
      ..color = AppColors.emerald.withValues(alpha: 0.55)
      ..strokeWidth = w * 0.025
      ..strokeCap = StrokeCap.round;
    for (var row = 0; row < 2; row++) {
      final y = h * (0.52 + row * 0.11);
      canvas.drawLine(Offset(w * 0.33, y), Offset(w * 0.45, y), linePaint);
      canvas.drawLine(Offset(w * 0.55, y), Offset(w * 0.67, y), linePaint);
    }
    canvas.drawLine(
        Offset(w * 0.5, h * 0.44), Offset(w * 0.5, h * 0.70), linePaint);
    canvas.drawCircle(
        Offset(w * 0.72, h * 0.72), w * 0.13, Paint()..color = AppColors.yellow);
    final tick = Paint()
      ..color = AppColors.emeraldDark
      ..strokeWidth = w * 0.045
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.655, h * 0.72)
        ..lineTo(w * 0.705, h * 0.77)
        ..lineTo(w * 0.79, h * 0.665),
      tick,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
