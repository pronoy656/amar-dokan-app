import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

/// Handwriting welcome shown before the splash screens.
/// "Welcome to" is written in purple like a pen moving across paper,
/// then "আমার দোকান" appears letter by letter with a pen nib and a
/// hand-drawn underline, holds a moment, then moves to splash.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  Timer? _timer;
  bool _leaving = false;

  static const _purple = Color(0xFF7C4DBE);
  static const _purpleDeep = Color(0xFF5B34A3);

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 3400))
      ..forward();
    _timer = Timer(const Duration(milliseconds: 4300), _finish);
  }

  void _finish() {
    if (_leaving || !mounted) return;
    _leaving = true;
    widget.onDone();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  double _seg(double a, double b) =>
      Curves.easeInOut.transform(((_c.value - a) / (b - a)).clamp(0.0, 1.0));

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _finish,
      child: Scaffold(
        body: Stack(
          children: [
            // Warm paper-like background: cream with a soft purple
            // wash from the top-left and a gentle lime hint bottom-right.
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFF1E9FC),
                      Color(0xFFFBF4E4),
                      Color(0xFFF3F8E2),
                    ],
                    stops: [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -70,
              left: -70,
              child: _blob(240, _purple.withValues(alpha: 0.16)),
            ),
            Positioned(
              bottom: -90,
              right: -60,
              child: _blob(260, const Color(0xFFA5D977).withValues(alpha: 0.20)),
            ),
            SafeArea(
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  final welcomeT = _seg(0.04, 0.34); // pen writes Welcome to
                  final nameT = _seg(0.38, 0.72); // আমার দোকান letter by letter
                  final lineT = _seg(0.72, 0.86); // hand-drawn underline
                  final logoT = _seg(0.80, 0.97);
                  final fadeOut = 1 - _seg(0.94, 1.0) * 0.0; // hold, no fade
                  return Opacity(
                    opacity: fadeOut,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Logo settles in after the writing finishes.
                          Opacity(
                            opacity: logoT,
                            child: Transform.scale(
                              scale: 0.7 + 0.3 * Curves.elasticOut.transform(logoT),
                              child: const AppLogo(size: 76),
                            ),
                          ),
                          const SizedBox(height: 30),
                          _HandwrittenLine(
                            text: 'Welcome to',
                            progress: welcomeT,
                            style: GoogleFonts.caveat(
                              fontSize: 54,
                              fontWeight: FontWeight.w700,
                              color: _purple,
                              height: 1.0,
                            ),
                            penColor: _purpleDeep,
                          ),
                          const SizedBox(height: 6),
                          _HandwrittenLine(
                            text: 'আমার দোকান',
                            progress: nameT,
                            style: GoogleFonts.hindSiliguri(
                              fontSize: 52,
                              fontWeight: FontWeight.w800,
                              color: AppColors.emeraldDark,
                              height: 1.15,
                            ),
                            penColor: AppColors.emerald,
                          ),
                          const SizedBox(height: 2),
                          // Hand-drawn wavy underline, drawn left to right.
                          SizedBox(
                            width: 230,
                            height: 16,
                            child: CustomPaint(
                              painter: _UnderlinePainter(lineT),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Opacity(
                            opacity: _seg(0.84, 0.98),
                            child: const Text(
                              'খাতা ছাড়াই দোকান চলছে!',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blob(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}

/// Reveals [text] left-to-right as if a pen is writing it: the visible
/// width grows with [progress] and a small pen nib rides the edge with
/// a slight up-down wobble, like a hand moving.
class _HandwrittenLine extends StatelessWidget {
  const _HandwrittenLine({
    required this.text,
    required this.progress,
    required this.style,
    required this.penColor,
  });

  final String text;
  final double progress;
  final TextStyle style;
  final Color penColor;

  @override
  Widget build(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    final w = painter.width;
    final h = painter.height;
    final revealed = w * progress;
    final writing = progress > 0 && progress < 1;
    final wobble = writing ? math.sin(progress * math.pi * 14) * 3.5 : 0.0;

    return SizedBox(
      width: w + 34,
      height: h + 8,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: ClipRect(
              child: Align(
                alignment: Alignment.centerLeft,
                widthFactor: progress.clamp(0.001, 1.0),
                child: Text(text, style: style, softWrap: false),
              ),
            ),
          ),
          if (writing)
            Positioned(
              left: revealed - 2,
              top: h * 0.52 + wobble,
              child: Transform.rotate(
                angle: -0.7,
                child: Icon(Icons.edit, size: 26, color: penColor),
              ),
            ),
        ],
      ),
    );
  }
}

class _UnderlinePainter extends CustomPainter {
  _UnderlinePainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    final paint = Paint()
      ..color = const Color(0xFFF2B33D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    final path = Path()..moveTo(2, size.height * 0.55);
    final endX = 2 + (size.width - 4) * t;
    // Gentle hand-drawn wave.
    for (double x = 2; x <= endX; x += 4) {
      path.lineTo(x, size.height * 0.55 + math.sin(x / 16) * 2.6);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_UnderlinePainter old) => old.t != t;
}
