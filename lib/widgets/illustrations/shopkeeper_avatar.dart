import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

enum AvatarPose { wave, khata, chart }

/// Shopkeeper mascot in the website style: warm skin tones, emerald shirt,
/// yellow cap/apron accents. Three poses for the splash screens.
class ShopkeeperAvatar extends StatelessWidget {
  const ShopkeeperAvatar({super.key, this.size = 150, this.pose = AvatarPose.wave});
  final double size;
  final AvatarPose pose;
  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size(size, size), painter: _AvatarPainter(pose));
}

class _AvatarPainter extends CustomPainter {
  _AvatarPainter(this.pose);
  final AvatarPose pose;
  static const skin = Color(0xFFC98A5E);
  static const skinDark = Color(0xFFB7791F);
  static const hair = Color(0xFF262626);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    Paint p(Color c) => Paint()..color = c;
    // Body: emerald shirt with yellow apron
    final body = Path()
      ..moveTo(w * 0.22, h)
      ..quadraticBezierTo(w * 0.24, h * 0.62, w * 0.5, h * 0.60)
      ..quadraticBezierTo(w * 0.76, h * 0.62, w * 0.78, h)
      ..close();
    canvas.drawPath(body, p(AppColors.emerald));
    final apron = Path()
      ..moveTo(w * 0.36, h)
      ..lineTo(w * 0.40, h * 0.72)
      ..lineTo(w * 0.60, h * 0.72)
      ..lineTo(w * 0.64, h)
      ..close();
    canvas.drawPath(apron, p(AppColors.yellow));
    // Neck + head
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.44, h * 0.50, w * 0.12, h * 0.14), Radius.circular(w * 0.04)), p(skinDark));
    canvas.drawCircle(Offset(w * 0.5, h * 0.36), w * 0.19, p(skin));
    canvas.drawCircle(Offset(w * 0.31, h * 0.37), w * 0.035, p(skin));
    canvas.drawCircle(Offset(w * 0.69, h * 0.37), w * 0.035, p(skin));
    // Hair + yellow cap brim
    canvas.drawArc(Rect.fromCircle(center: Offset(w * 0.5, h * 0.345), radius: w * 0.195), math.pi, math.pi, true, p(hair));
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.30, h * 0.20, w * 0.40, h * 0.045), Radius.circular(w * 0.03)), p(AppColors.yellow));
    // Eyes, brows, smile, cheeks
    for (final x in [0.435, 0.565]) {
      canvas.drawCircle(Offset(w * x, h * 0.375), w * 0.016, p(hair));
      canvas.drawLine(Offset(w * (x - 0.035), h * 0.335), Offset(w * (x + 0.035), h * 0.33),
          Paint()..color = hair..strokeWidth = w * 0.014..strokeCap = StrokeCap.round);
    }
    canvas.drawArc(Rect.fromCircle(center: Offset(w * 0.5, h * 0.425), radius: w * 0.07), 0.25, math.pi - 0.5, false,
        Paint()..color = hair..strokeWidth = w * 0.016..strokeCap = StrokeCap.round..style = PaintingStyle.stroke);
    for (final x in [0.375, 0.625]) {
      canvas.drawCircle(Offset(w * x, h * 0.44), w * 0.032, p(const Color(0xFFF2A49B).withValues(alpha: 0.75)));
    }
    // Arms / pose props
    final arm = Paint()..color = AppColors.emerald..strokeWidth = w * 0.085..strokeCap = StrokeCap.round;
    final hand = p(skin);
    switch (pose) {
      case AvatarPose.wave:
        canvas.drawLine(Offset(w * 0.72, h * 0.68), Offset(w * 0.88, h * 0.44), arm);
        canvas.drawCircle(Offset(w * 0.89, h * 0.42), w * 0.045, hand);
        canvas.drawLine(Offset(w * 0.28, h * 0.68), Offset(w * 0.20, h * 0.88), arm);
        canvas.drawCircle(Offset(w * 0.19, h * 0.90), w * 0.042, hand);
      case AvatarPose.khata:
        canvas.drawLine(Offset(w * 0.28, h * 0.68), Offset(w * 0.36, h * 0.84), arm);
        canvas.drawLine(Offset(w * 0.72, h * 0.68), Offset(w * 0.64, h * 0.84), arm);
        final book = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.30, h * 0.76, w * 0.40, h * 0.20), Radius.circular(w * 0.03));
        canvas.drawRRect(book, p(Colors.white));
        canvas.drawLine(Offset(w * 0.5, h * 0.78), Offset(w * 0.5, h * 0.94),
            Paint()..color = AppColors.border..strokeWidth = w * 0.012);
        final line = Paint()..color = AppColors.emerald.withValues(alpha: 0.6)..strokeWidth = w * 0.014..strokeCap = StrokeCap.round;
        for (var i = 0; i < 3; i++) {
          final y = h * (0.815 + i * 0.05);
          canvas.drawLine(Offset(w * 0.345, y), Offset(w * 0.46, y), line);
          canvas.drawLine(Offset(w * 0.54, y), Offset(w * 0.655, y), line);
        }
        canvas.drawCircle(Offset(w * 0.35, h * 0.86), w * 0.04, hand);
        canvas.drawCircle(Offset(w * 0.65, h * 0.86), w * 0.04, hand);
      case AvatarPose.chart:
        canvas.drawLine(Offset(w * 0.28, h * 0.68), Offset(w * 0.18, h * 0.86), arm);
        canvas.drawCircle(Offset(w * 0.17, h * 0.88), w * 0.042, hand);
        canvas.drawLine(Offset(w * 0.72, h * 0.68), Offset(w * 0.84, h * 0.58), arm);
        canvas.drawCircle(Offset(w * 0.85, h * 0.57), w * 0.042, hand);
        // Phone with rising chart
        final phone = RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.76, h * 0.30, w * 0.17, h * 0.28), Radius.circular(w * 0.03));
        canvas.drawRRect(phone, p(AppColors.emeraldDark));
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.775, h * 0.325, w * 0.14, h * 0.21), Radius.circular(w * 0.02)), p(Colors.white));
        final chart = Paint()..color = const Color(0xFF5B8A2E)..strokeWidth = w * 0.016..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
        canvas.drawPath(Path()..moveTo(w * 0.79, h * 0.50)..lineTo(w * 0.825, h * 0.45)..lineTo(w * 0.855, h * 0.47)..lineTo(w * 0.90, h * 0.39), chart);
    }
  }

  @override
  bool shouldRepaint(covariant _AvatarPainter old) => old.pose != pose;
}
