import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Welcome shown before splash: ONLY "Welcome to আমার দোকান",
/// written fast in a bent cursive handwriting style, as if someone
/// is writing it. No logo, no pencil, no underline, no tagline.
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

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1900))
      ..forward();
    _timer = Timer(const Duration(milliseconds: 2400), _finish);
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
        body: Stack(children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFF1E9FC), Color(0xFFFBF4E4), Color(0xFFF3F8E2)],
                  stops: [0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),
          SafeArea(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _WritingLine(
                      text: 'Welcome to',
                      progress: _seg(0.02, 0.42),
                      style: GoogleFonts.caveat(
                        fontSize: 58,
                        fontWeight: FontWeight.w700,
                        color: _purple,
                        height: 1.0,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Bengali in a rounded, slightly slanted hand style
                    Transform(
                      transform: Matrix4.skewX(-0.08),
                      child: _WritingLine(
                        text: 'আমার দোকান',
                        progress: _seg(0.44, 0.92),
                        style: GoogleFonts.balooDa2(
                          fontSize: 54,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0B6350),
                          height: 1.15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

/// Reveals text left-to-right like handwriting, with a soft ink edge.
class _WritingLine extends StatelessWidget {
  const _WritingLine({required this.text, required this.progress, required this.style});
  final String text;
  final double progress;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    return SizedBox(
      width: painter.width,
      height: painter.height,
      child: ClipRect(
        child: Align(
          alignment: Alignment.centerLeft,
          widthFactor: progress.clamp(0.001, 1.0),
          child: Text(text, style: style, softWrap: false),
        ),
      ),
    );
  }
}
