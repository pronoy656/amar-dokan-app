import 'dart:math' as math;
import 'package:flutter/material.dart';

enum DayPart { morning, afternoon, evening, night }

DayPart dayPartNow([DateTime? t]) {
  final h = (t ?? DateTime.now()).hour;
  if (h >= 5 && h < 11) return DayPart.morning;
  if (h >= 11 && h < 16) return DayPart.afternoon;
  if (h >= 16 && h < 19) return DayPart.evening;
  return DayPart.night;
}

String dayGreeting(DayPart p) => switch (p) {
      DayPart.morning => 'শুভ সকাল',
      DayPart.afternoon => 'শুভ দুপুর',
      DayPart.evening => 'শুভ সন্ধ্যা',
      DayPart.night => 'শুভ রাত্রি',
    };

/// Beautiful 2D village scenario drawn in code: sky, sun/moon,
/// clouds, hills, tin-roof houses, trees, pond and paddy field.
/// Colours change with the time of day.
class VillageScene extends StatelessWidget {
  const VillageScene({super.key, this.part});
  final DayPart? part;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _VillagePainter(part ?? dayPartNow()),
      size: Size.infinite,
    );
  }
}

class _Palette {
  const _Palette(this.sky, this.sun, this.hillFar, this.hillNear, this.field, this.pond, this.roof, this.wall, this.tree);
  final List<Color> sky;
  final Color sun, hillFar, hillNear, field, pond, roof, wall, tree;
}

const _palettes = <DayPart, _Palette>{
  DayPart.morning: _Palette(
    [Color(0xFFFFE3B3), Color(0xFFFFF3D6), Color(0xFFE8F6D8)],
    Color(0xFFFFB84D), Color(0xFFB9D99A), Color(0xFF8FC97A),
    Color(0xFFA8D977), Color(0xFFBFE3E0), Color(0xFFC65D3B),
    Color(0xFFFFF6E5), Color(0xFF4E9A51)),
  DayPart.afternoon: _Palette(
    [Color(0xFFBFE6F5), Color(0xFFE6F7E9), Color(0xFFF7F3D9)],
    Color(0xFFFFD34D), Color(0xFF9CCB86), Color(0xFF6FB45E),
    Color(0xFF8FD16B), Color(0xFF9FD8D4), Color(0xFFB84A2E),
    Color(0xFFFFFBF0), Color(0xFF2F7D3B)),
  DayPart.evening: _Palette(
    [Color(0xFF7B6BB5), Color(0xFFF2A65A), Color(0xFFFFD9A0)],
    Color(0xFFFF8C42), Color(0xFF6B7FA3), Color(0xFF4E7A5A),
    Color(0xFF5E9A5E), Color(0xFFF2B880), Color(0xFF8C3B2E),
    Color(0xFFFFE8D6), Color(0xFF2E5E3A)),
  DayPart.night: _Palette(
    [Color(0xFF1E2A4A), Color(0xFF33477A), Color(0xFF4A5E8A)],
    Color(0xFFF5EFD0), Color(0xFF2E4258), Color(0xFF24382E),
    Color(0xFF2E4A34), Color(0xFF3E5E7A), Color(0xFF5A2E28),
    Color(0xFFE8DCC8), Color(0xFF1E3A28)),
};

class _VillagePainter extends CustomPainter {
  _VillagePainter(this.part);
  final DayPart part;

  @override
  void paint(Canvas canvas, Size size) {
    final p = _palettes[part]!;
    final w = size.width, h = size.height;
    final paint = Paint();

    // Sky
    paint.shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: p.sky,
    ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), paint);
    paint.shader = null;

    // Sun / moon with soft glow
    final sunPos = switch (part) {
      DayPart.morning => Offset(w * 0.80, h * 0.34),
      DayPart.afternoon => Offset(w * 0.82, h * 0.20),
      DayPart.evening => Offset(w * 0.78, h * 0.52),
      DayPart.night => Offset(w * 0.82, h * 0.22),
    };
    paint.color = p.sun.withValues(alpha: 0.28);
    canvas.drawCircle(sunPos, 44, paint);
    paint.color = p.sun;
    canvas.drawCircle(sunPos, part == DayPart.night ? 17 : 24, paint);
    if (part == DayPart.night) {
      paint.color = p.sky.first;
      canvas.drawCircle(sunPos + const Offset(9, -5), 14, paint);
      paint.color = Colors.white.withValues(alpha: 0.85);
      for (final s in [(0.12, 0.14), (0.30, 0.08), (0.52, 0.16), (0.64, 0.07), (0.42, 0.26)]) {
        canvas.drawCircle(Offset(w * s.$1, h * s.$2), 1.8, paint);
      }
    }

    // Clouds
    paint.color = Colors.white.withValues(alpha: part == DayPart.night ? 0.14 : 0.75);
    _cloud(canvas, paint, Offset(w * 0.20, h * 0.20), 1.0);
    _cloud(canvas, paint, Offset(w * 0.55, h * 0.12), 0.7);

    // Birds
    if (part != DayPart.night) {
      paint
        ..color = const Color(0xFF3A4A42).withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round;
      for (final b in [(0.34, 0.30), (0.42, 0.25), (0.60, 0.32)]) {
        final c = Offset(w * b.$1, h * b.$2);
        canvas.drawArc(Rect.fromCircle(center: c + const Offset(-6, 0), radius: 6),
            math.pi * 1.15, math.pi * 0.7, false, paint);
        canvas.drawArc(Rect.fromCircle(center: c + const Offset(6, 0), radius: 6),
            math.pi * 1.15, math.pi * 0.7, false, paint);
      }
      paint.style = PaintingStyle.fill;
    }

    // Distant tree line (layered silhouettes for depth)
    paint.color = p.hillFar.withValues(alpha: 0.75);
    for (var i = 0; i < 14; i++) {
      final x = w * (i / 13);
      final r = 13.0 + (i % 3) * 5;
      canvas.drawCircle(Offset(x, h * 0.575 - (i % 2) * 5), r, paint);
    }
    // Morning mist band
    if (part == DayPart.morning) {
      paint.color = Colors.white.withValues(alpha: 0.30);
      canvas.drawRect(Rect.fromLTWH(0, h * 0.54, w, h * 0.07), paint);
    }

    // Far hill + near hill
    paint.color = p.hillFar;
    canvas.drawPath(_hill(w, h, 0.58, 26), paint);
    paint.color = p.hillNear;
    canvas.drawPath(_hill(w, h, 0.70, 20), paint);

    // Trees on hills: round trees + tall palms for a real village feel
    _tree(canvas, p, Offset(w * 0.08, h * 0.66), 1.0);
    _tree(canvas, p, Offset(w * 0.92, h * 0.64), 1.15);
    _tree(canvas, p, Offset(w * 0.66, h * 0.70), 0.8);
    _tree(canvas, p, Offset(w * 0.34, h * 0.68), 0.7);
    _palm(canvas, p, Offset(w * 0.55, h * 0.72), 1.0);
    _palm(canvas, p, Offset(w * 0.04, h * 0.80), 1.25);
    _palm(canvas, p, Offset(w * 0.97, h * 0.82), 1.1);
    // Banana leaves cluster
    _bush(canvas, p, Offset(w * 0.24, h * 0.80), 1.0);
    _bush(canvas, p, Offset(w * 0.84, h * 0.78), 0.85);

    // Houses: composition differs by time of day, not just colours.
    switch (part) {
      case DayPart.morning: // river village waking up, shop left
        _house(canvas, p, Offset(w * 0.18, h * 0.88), 82, 58, shop: true);
        _house(canvas, p, Offset(w * 0.52, h * 0.86), 62, 46);
        _house(canvas, p, Offset(w * 0.78, h * 0.82), 48, 36);
      case DayPart.afternoon: // busy market row, shop centre
        _house(canvas, p, Offset(w * 0.14, h * 0.84), 56, 42);
        _house(canvas, p, Offset(w * 0.48, h * 0.90), 96, 64, shop: true);
        _house(canvas, p, Offset(w * 0.84, h * 0.84), 56, 42);
      case DayPart.evening: // homes with lit windows, shop right
        _house(canvas, p, Offset(w * 0.16, h * 0.86), 66, 50);
        _house(canvas, p, Offset(w * 0.46, h * 0.82), 50, 38);
        _house(canvas, p, Offset(w * 0.80, h * 0.90), 84, 60, shop: true);
      case DayPart.night: // quiet homes under moon, no shop awning focus
        _house(canvas, p, Offset(w * 0.22, h * 0.88), 72, 54);
        _house(canvas, p, Offset(w * 0.58, h * 0.84), 58, 44);
        _house(canvas, p, Offset(w * 0.84, h * 0.88), 64, 48);
    }
    _partExtras(canvas, p, w, h);
    // Haystack beside the shop
    paint.color = const Color(0xFFE3B95B);
    final hay = Path()
      ..moveTo(w * 0.30, h * 0.90)
      ..quadraticBezierTo(w * 0.335, h * 0.78, w * 0.37, h * 0.90)
      ..close();
    canvas.drawPath(hay, paint);
    paint
      ..color = const Color(0xFFC9973F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    for (var i = 0; i < 4; i++) {
      canvas.drawArc(
          Rect.fromCenter(center: Offset(w * 0.335, h * 0.90), width: 34 - i * 6, height: 30 - i * 5),
          math.pi, math.pi, false, paint);
    }
    paint.style = PaintingStyle.fill;
    // Dirt path from shop to foreground
    paint.color = const Color(0xFFE8D3AC).withValues(alpha: 0.9);
    final path = Path()
      ..moveTo(w * 0.14, h * 0.90)
      ..lineTo(w * 0.20, h * 0.90)
      ..lineTo(w * 0.30, h)
      ..lineTo(w * 0.08, h)
      ..close();
    canvas.drawPath(path, paint);
    // Bamboo fence along the field edge
    paint.color = const Color(0xFF9A7B4F);
    for (var i = 0; i < 18; i++) {
      final x = w * (0.40 + i * 0.033);
      canvas.drawRect(Rect.fromLTWH(x, h * 0.885, 3, 15), paint);
    }
    canvas.drawRect(Rect.fromLTWH(w * 0.40, h * 0.895, w * 0.57, 3), paint);

    // Paddy field foreground with rows
    paint.color = p.field;
    canvas.drawRect(Rect.fromLTWH(0, h * 0.88, w, h * 0.12), paint);
    paint
      ..color = Colors.white.withValues(alpha: 0.20)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < 7; i++) {
      final x = w * (0.06 + i * 0.15);
      canvas.drawLine(Offset(x, h), Offset(w * 0.5 + (x - w * 0.5) * 0.55, h * 0.885), paint);
    }
    paint.style = PaintingStyle.fill;

    // Pond with reflection, ripples and a small boat
    paint.color = p.pond.withValues(alpha: 0.92);
    canvas.drawOval(Rect.fromCenter(
        center: Offset(w * 0.84, h * 0.945), width: w * 0.30, height: 22), paint);
    paint
      ..color = Colors.white.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawOval(Rect.fromCenter(
        center: Offset(w * 0.80, h * 0.945), width: w * 0.16, height: 10), paint);
    canvas.drawOval(Rect.fromCenter(
        center: Offset(w * 0.90, h * 0.955), width: w * 0.10, height: 7), paint);
    paint.style = PaintingStyle.fill;
    // Boat
    paint.color = const Color(0xFF7A4A2B);
    final boat = Path()
      ..moveTo(w * 0.80, h * 0.935)
      ..lineTo(w * 0.875, h * 0.935)
      ..lineTo(w * 0.86, h * 0.95)
      ..lineTo(w * 0.815, h * 0.95)
      ..close();
    canvas.drawPath(boat, paint);
    canvas.drawRect(Rect.fromLTWH(w * 0.832, h * 0.905, 3, h * 0.032), paint);
    paint.color = const Color(0xFFFFF6E5);
    final sail = Path()
      ..moveTo(w * 0.84, h * 0.907)
      ..lineTo(w * 0.84, h * 0.933)
      ..lineTo(w * 0.862, h * 0.933)
      ..close();
    canvas.drawPath(sail, paint);
    // Foreground grass tufts + tiny flowers
    paint.color = p.tree;
    for (var i = 0; i < 26; i++) {
      final x = w * ((i * 37 % 100) / 100);
      final y = h * (0.965 + (i % 3) * 0.012);
      canvas.drawLine(Offset(x, y), Offset(x - 3, y - 9), paint..strokeWidth = 2..style = PaintingStyle.stroke);
      canvas.drawLine(Offset(x, y), Offset(x + 3, y - 10), paint);
    }
    paint.style = PaintingStyle.fill;
    for (var i = 0; i < 10; i++) {
      paint.color = i.isEven ? const Color(0xFFFFD34D) : const Color(0xFFFF9FB2);
      canvas.drawCircle(Offset(w * ((i * 53 % 95) / 100 + 0.02), h * 0.972), 2.6, paint);
    }
  }

  void _partExtras(Canvas canvas, _Palette p, double w, double h) {
    final paint = Paint();
    switch (part) {
      case DayPart.morning: // mist layers + rooster silhouette on fence
        paint.color = Colors.white.withValues(alpha: 0.35);
        canvas.drawRect(Rect.fromLTWH(0, h * 0.62, w, h * 0.05), paint);
        canvas.drawRect(Rect.fromLTWH(0, h * 0.72, w, h * 0.04), paint);
      case DayPart.afternoon: // market umbrellas
        for (final x in [0.30, 0.66]) {
          paint.color = const Color(0xFFE4572E);
          canvas.drawArc(Rect.fromCenter(center: Offset(w*x, h*0.86), width: 54, height: 30), 3.14, 3.14, true, paint);
          paint.color = const Color(0xFF6B4A2F);
          canvas.drawRect(Rect.fromLTWH(w*x-1.5, h*0.86, 3, 20), paint);
        }
      case DayPart.evening: // hanging lamps with glow
        for (final x in [0.28, 0.62]) {
          paint.color = const Color(0xFFFFC94D).withValues(alpha: 0.30);
          canvas.drawCircle(Offset(w*x, h*0.80), 20, paint);
          paint.color = const Color(0xFFFFC94D);
          canvas.drawCircle(Offset(w*x, h*0.80), 6, paint);
        }
      case DayPart.night: // fireflies
        paint.color = const Color(0xFFFFE98A);
        for (var i = 0; i < 18; i++) {
          canvas.drawCircle(Offset(w*((i*47%90)/100+0.05), h*(0.66+(i%5)*0.05)), 2.2, paint);
        }
    }
  }

  Path _hill(double w, double h, double base, double amp) {
    final path = Path()..moveTo(0, h * base);
    path.quadraticBezierTo(w * 0.28, h * base - amp, w * 0.55, h * base);
    path.quadraticBezierTo(w * 0.80, h * base + amp * 0.5, w, h * base - amp * 0.4);
    path.lineTo(w, h);
    path.lineTo(0, h);
    path.close();
    return path;
  }

  void _cloud(Canvas canvas, Paint paint, Offset c, double s) {
    canvas.drawCircle(c, 15 * s, paint);
    canvas.drawCircle(c + Offset(18 * s, 3 * s), 11 * s, paint);
    canvas.drawCircle(c + Offset(-18 * s, 4 * s), 10 * s, paint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromCenter(center: c + Offset(0, 6 * s), width: 52 * s, height: 14 * s),
            const Radius.circular(8)),
        paint);
  }

  void _tree(Canvas canvas, _Palette p, Offset base, double s) {
    final paint = Paint()..color = const Color(0xFF6B4A2F);
    canvas.drawRect(Rect.fromCenter(center: base, width: 6 * s, height: 26 * s), paint);
    paint.color = p.tree;
    canvas.drawCircle(base + Offset(0, -26 * s), 19 * s, paint);
    canvas.drawCircle(base + Offset(-14 * s, -14 * s), 13 * s, paint);
    canvas.drawCircle(base + Offset(14 * s, -14 * s), 13 * s, paint);
  }

  void _palm(Canvas canvas, _Palette p, Offset base, double s) {
    final paint = Paint()
      ..color = const Color(0xFF7A5A38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5 * s
      ..strokeCap = StrokeCap.round;
    final top = base + Offset(10 * s, -64 * s);
    canvas.drawPath(
        Path()
          ..moveTo(base.dx, base.dy)
          ..quadraticBezierTo(base.dx + 2 * s, base.dy - 34 * s, top.dx, top.dy),
        paint);
    paint
      ..color = p.tree
      ..strokeWidth = 4 * s;
    for (final a in [-2.6, -2.0, -1.4, -0.8, -0.2]) {
      final end = top + Offset(math.cos(a) * 34 * s, math.sin(a) * 20 * s + 12 * s);
      canvas.drawPath(
          Path()
            ..moveTo(top.dx, top.dy)
            ..quadraticBezierTo(top.dx + math.cos(a) * 20 * s,
                top.dy + math.sin(a) * 18 * s - 8 * s, end.dx, end.dy),
          paint);
    }
    paint.style = PaintingStyle.fill;
    paint.color = const Color(0xFF8A6A3B);
    canvas.drawCircle(top + Offset(-4 * s, 4 * s), 4 * s, paint);
    canvas.drawCircle(top + Offset(4 * s, 5 * s), 4 * s, paint);
  }

  void _bush(Canvas canvas, _Palette p, Offset base, double s) {
    final paint = Paint()..color = p.tree;
    canvas.drawCircle(base, 15 * s, paint);
    canvas.drawCircle(base + Offset(-14 * s, 5 * s), 11 * s, paint);
    canvas.drawCircle(base + Offset(14 * s, 5 * s), 11 * s, paint);
    paint.color = Colors.white.withValues(alpha: 0.16);
    canvas.drawCircle(base + Offset(-5 * s, -6 * s), 7 * s, paint);
  }

  void _house(Canvas canvas, _Palette p, Offset bottomCenter, double w, double h,
      {bool shop = false}) {
    final paint = Paint();
    final left = bottomCenter.dx - w / 2;
    final top = bottomCenter.dy - h;
    // Ground shadow
    paint.color = Colors.black.withValues(alpha: 0.14);
    canvas.drawOval(Rect.fromCenter(
        center: Offset(bottomCenter.dx, bottomCenter.dy + 3), width: w * 1.15, height: 12), paint);
    // Wall
    paint.color = p.wall;
    canvas.drawRRect(
        RRect.fromRectAndCorners(Rect.fromLTWH(left, top + 14, w, h - 14),
            bottomLeft: const Radius.circular(4), bottomRight: const Radius.circular(4)),
        paint);
    // Tin roof
    paint.color = p.roof;
    final roof = Path()
      ..moveTo(left - 7, top + 16)
      ..lineTo(bottomCenter.dx, top - 8)
      ..lineTo(left + w + 7, top + 16)
      ..close();
    canvas.drawPath(roof, paint);
    // Tin roof ridge lines
    paint
      ..color = Colors.white.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    for (var i = 1; i < 5; i++) {
      final t = i / 5;
      canvas.drawLine(Offset(left - 7 + (w + 14) * t * 0.5, top + 16 - 24 * t),
          Offset(bottomCenter.dx + (w / 2 + 7) * t, top + 16), paint);
    }
    paint.style = PaintingStyle.fill;
    // Door + window (warm light at evening/night)
    final lit = part == DayPart.evening || part == DayPart.night;
    paint.color = const Color(0xFF5A3A26);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(bottomCenter.dx - 8, bottomCenter.dy - 26, 16, 26),
            const Radius.circular(3)),
        paint);
    paint.color = lit ? const Color(0xFFFFC94D) : const Color(0xFF9FD8D4);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(left + 8, top + 24, 13, 13), const Radius.circular(3)),
        paint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(left + w - 21, top + 24, 13, 13), const Radius.circular(3)),
        paint);
    if (shop) {
      // Striped shop awning
      for (var i = 0; i < 6; i++) {
        paint.color = i.isEven ? const Color(0xFF0B6350) : const Color(0xFFFFF6E5);
        canvas.drawRect(
            Rect.fromLTWH(left - 4 + i * (w + 8) / 6, top + 15, (w + 8) / 6, 9), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_VillagePainter old) => old.part != part;
}
