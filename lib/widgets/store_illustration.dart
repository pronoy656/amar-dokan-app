import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Demo storefront illustration for a shop card: striped awning,
/// shelves with colourful jars, counter. [variant] shifts the palette
/// so each demo store looks like its own shop.
class StoreIllustration extends StatelessWidget {
  const StoreIllustration({super.key, this.variant = 0, this.height = 92});
  final int variant;
  final double height;

  static const _palettes = [
    (Color(0xFF0B6350), AppColors.yellow, Color(0xFFECFCCB)),
    (Color(0xFF7C5CBF), Color(0xFFF6D34A), Color(0xFFEDE9FE)),
    (Color(0xFFB7791F), Color(0xFFA5D977), Color(0xFFFFF3C4)),
  ];

  @override
  Widget build(BuildContext context) {
    final (main, accent, bg) = _palettes[variant % _palettes.length];
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: CustomPaint(
        painter: _StorePainter(main, accent),
        size: Size(double.infinity, height),
      ),
    );
  }
}

class _StorePainter extends CustomPainter {
  _StorePainter(this.main, this.accent);
  final Color main;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    Paint p(Color c) => Paint()..color = c;
    // Awning: alternating stripes with a scalloped edge
    const stripes = 8;
    for (var i = 0; i < stripes; i++) {
      final x = w * 0.06 + (w * 0.88 / stripes) * i;
      final sw = w * 0.88 / stripes;
      canvas.drawRect(
          Rect.fromLTWH(x, h * 0.10, sw, h * 0.20),
          p(i.isEven ? main : Colors.white));
      canvas.drawCircle(Offset(x + sw / 2, h * 0.30), sw / 2,
          p(i.isEven ? main : Colors.white));
    }
    // Shelves with jars
    const jarColors = [
      Color(0xFFF2A49B), Color(0xFFF6D34A), Color(0xFFA5D977),
      Color(0xFFB7A6E8), Color(0xFF8FD0C5), Color(0xFFF6B26B),
    ];
    for (var row = 0; row < 2; row++) {
      final shelfY = h * (0.58 + row * 0.24);
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(w * 0.12, shelfY, w * 0.76, h * 0.045),
              Radius.circular(h * 0.02)),
          p(main.withValues(alpha: 0.75)));
      for (var i = 0; i < 6; i++) {
        final jx = w * 0.16 + i * w * 0.125;
        final jh = h * (0.13 + ((i + row) % 3) * 0.025);
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTWH(jx, shelfY - jh, w * 0.075, jh),
                Radius.circular(h * 0.03)),
            p(jarColors[(i + row * 3) % jarColors.length]));
        canvas.drawRect(
            Rect.fromLTWH(jx + w * 0.012, shelfY - jh - h * 0.035,
                w * 0.05, h * 0.035),
            p(accent));
      }
    }
    // Counter line
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.06, h * 0.90, w * 0.88, h * 0.06),
            Radius.circular(h * 0.03)),
        p(main));
  }

  @override
  bool shouldRepaint(covariant _StorePainter old) =>
      old.main != main || old.accent != accent;
}

/// Customer avatar: warm gradient circle with a friendly face.
/// Tapping it opens the profile (handled by the caller).
class CustomerAvatar extends StatelessWidget {
  const CustomerAvatar({super.key, this.size = 52});
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
            colors: [Color(0xFFF6D34A), Color(0xFFA5D977)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        border: Border.all(color: Colors.white, width: 2.4),
        boxShadow: [
          BoxShadow(
              color: AppColors.emeraldDark.withValues(alpha: 0.16),
              blurRadius: 14,
              offset: const Offset(0, 6)),
        ],
      ),
      child: CustomPaint(painter: _FacePainter()),
    );
  }
}

class _FacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    Paint p(Color c) => Paint()..color = c;
    const skin = Color(0xFFC98A5E);
    const hair = Color(0xFF262626);
    // Shoulders (emerald panjabi) + head
    canvas.drawArc(
        Rect.fromCircle(center: Offset(w * 0.5, h * 1.02), radius: w * 0.34),
        3.35, 2.75, true, p(AppColors.emerald));
    canvas.drawCircle(Offset(w * 0.5, h * 0.44), w * 0.21, p(skin));
    canvas.drawArc(
        Rect.fromCircle(center: Offset(w * 0.5, h * 0.42), radius: w * 0.215),
        3.14, 3.14, true, p(hair));
    for (final x in [0.435, 0.565]) {
      canvas.drawCircle(Offset(w * x, h * 0.47), w * 0.018, p(hair));
    }
    canvas.drawArc(
        Rect.fromCircle(center: Offset(w * 0.5, h * 0.52), radius: w * 0.075),
        0.3, 2.55, false,
        Paint()
          ..color = hair
          ..strokeWidth = w * 0.02
          ..strokeCap = StrokeCap.round
          ..style = PaintingStyle.stroke);
    for (final x in [0.375, 0.625]) {
      canvas.drawCircle(Offset(w * x, h * 0.545), w * 0.034,
          p(const Color(0xFFF2A49B).withValues(alpha: 0.8)));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
