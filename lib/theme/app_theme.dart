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
  static const limeBar = Color(0xFFC4E8A6);
  static const limeBarStrong = Color(0xFFA5D977);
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

/// Website palette (landing), softened: gentle pastel cream base with very
/// soft yellow / lime / lavender hints behind frosted glass cards, so the
/// background stays calm and never strains the eyes.
class GlassBackground extends StatelessWidget {
  const GlassBackground({super.key, required this.child, this.purpleTop = true});
  final Widget child;

  /// From the splash screens on: a light purple tint starts at the
  /// top-left corner and melts into the cream, taking the edge off the
  /// yellow-green. The purple at the bottom then feels intentional
  /// instead of one heavy patch. Never a full purple screen.
  final bool purpleTop;
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: purpleTop
                  ? const [
                      Color(0xFFECE3FA), // light purple tint, top-left corner
                      Color(0xFFFAF3E4), // melts into warm cream
                      AppColors.cream,
                      Color(0xFFF4F0FC), // faint lavender at the bottom
                    ]
                  : const [
                      Color(0xFFFCF3DC), // whisper of pastel yellow
                      Color(0xFFF3F8E8), // whisper of lime
                      AppColors.cream,
                      Color(0xFFF2EEFB), // whisper of lavender
                    ],
              stops: const [0, .32, .62, 1],
            ),
          ),
        ),
      ),
      if (purpleTop)
        const Positioned(top: -120, left: -60, child: _Blob(300, Color(0xFFDCCFF5), 0.55)),
      const Positioned(top: -90, right: -70, child: _Blob(240, Color(0xFFFBE9A7), 0.28)),
      const Positioned(top: 220, left: -120, child: _Blob(220, Color(0xFFDCEFC0), 0.3)),
      Positioned(bottom: -80, right: -60, child: _Blob(250, const Color(0xFFE4DCF7), purpleTop ? 0.32 : 0.5)),
      const Positioned(bottom: 220, left: -90, child: _Blob(170, Color(0xFFF7DCE8), 0.35)),
      child,
    ]);
  }
}

class _Blob extends StatelessWidget {
  const _Blob(this.size, this.color, this.alpha);
  final double size;
  final Color color;
  final double alpha;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [
            color.withValues(alpha: alpha),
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
        color: Colors.white.withValues(alpha: 0.58),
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
