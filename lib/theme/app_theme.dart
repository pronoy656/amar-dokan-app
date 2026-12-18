import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const emerald = Color(0xFF0B6350);
  static const emeraldDark = Color(0xFF074A3C);
  static const cream = Color(0xFFFAF6EE);
  static const border = Color(0xFFE7DFC8);
  static const yellow = Color(0xFFF6D34A);
  static const yellowSoft = Color(0xFFFFF3C4);
  static const lavender = Color(0xFFEDE9FE);
  static const lime = Color(0xFFECFCCB);
  static const limeBar = Color(0xFFB7E58C);
  static const limeBarStrong = Color(0xFF8FD14F);
  static const pinkSoft = Color(0xFFFDECEC);
  static const ink = Color(0xFF1C2420);
  static const muted = Color(0xFF68756E);
  static const danger = Color(0xFFDC2626);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.emerald,
      primary: AppColors.emerald,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.cream,
  );
  final text = GoogleFonts.hindSiliguriTextTheme(base.textTheme).apply(
    bodyColor: AppColors.ink,
    displayColor: AppColors.ink,
  );
  return base.copyWith(
    textTheme: text,
    cardTheme: CardThemeData(
      color: Colors.white.withValues(alpha: 0.62),
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.85), width: 1.2),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.72),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.emerald, width: 1.6),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.emerald,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      elevation: 0,
      height: 68,
      indicatorColor: AppColors.lime,
      indicatorShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: states.contains(WidgetState.selected)
              ? AppColors.emeraldDark
              : AppColors.muted,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 22,
          color: states.contains(WidgetState.selected)
              ? AppColors.emeraldDark
              : AppColors.muted,
        ),
      ),
    ),
  );
}

/// English digits -> Bangla digits, matching the design mockups.
String bn(Object value) {
  const digits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
  return value.toString().replaceAllMapped(
        RegExp(r'[0-9]'),
        (m) => digits[int.parse(m.group(0)!)],
      );
}

String taka(num value) {
  final s = value.toStringAsFixed(0);
  final buffer = StringBuffer('৳');
  for (var i = 0; i < s.length; i++) {
    buffer.write(s[i]);
    final remaining = s.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) buffer.write(',');
  }
  return bn(buffer.toString());
}

/// Screen heading used by every tab: big title, muted subtitle, no app bar.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(subtitle!,
              style: const TextStyle(fontSize: 14, color: AppColors.muted)),
        ],
      ],
    );
  }
}

/// Website palette (landing): warm cream base with pastel yellow / lime /
/// lavender blobs behind frosted glass cards (Variant B glass, website colours).
class GlassBackground extends StatelessWidget {
  const GlassBackground({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      const Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft,end: Alignment.bottomRight,colors:[Color(0xFFFFE98A),Color(0xFFCDEFA3),AppColors.cream,Color(0xFFD9CFF5)],stops:[0,.34,.58,1])))),
      const Positioned(top: -90, right: -70, child: _Blob(260, Color(0xFFF6D34A))),
      const Positioned(top: 180, left: -110, child: _Blob(240, Color(0xFFCDEFA3))),
      const Positioned(bottom: -80, right: -60, child: _Blob(250, Color(0xFFD9CFF5))),
      const Positioned(bottom: 220, left: -90, child: _Blob(170, Color(0xFFF9C6DE))),
      child,
    ]);
  }
}

class _Blob extends StatelessWidget {
  const _Blob(this.size, this.color);
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [
            color.withValues(alpha: 0.85),
            color.withValues(alpha: 0.0),
          ]),
        ),
      );
}

/// Frosted glass card: translucent white, white rim, soft shadow.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.radius = 26});
  final Widget child;
  final EdgeInsets padding;
  final double radius;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.48),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: Colors.white.withValues(alpha: 0.85), width: 1.2),
        boxShadow: [
          BoxShadow(color: AppColors.emeraldDark.withValues(alpha: 0.08), blurRadius: 24, offset: const Offset(0, 10)),
        ],
      ),
      child: child,
        ),
      ),
    );
  }
}
