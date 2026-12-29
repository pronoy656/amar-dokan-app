import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';

/// Welcome shown before splash: ONLY "Welcome to আমার দোকান",
/// written letter by letter in a bent cursive handwriting style,
/// as if someone is writing it: W, then e, then l... then the
/// Bengali word cluster by cluster. No logo, no pencil, no
/// underline, no tagline.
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

  // Bengali written cluster by cluster so conjuncts never break.
  static const _welcomeLetters = [
    'W', 'e', 'l', 'c', 'o', 'm', 'e', ' ', 't', 'o'
  ];
  static const _shopClusters = ['আ', 'মা', 'র', ' ', 'দো', 'কা', 'ন'];

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2600))
      ..forward();
    _timer = Timer(const Duration(milliseconds: 3200), _finish);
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

  /// Progress (0..1) of letter [i] of [count] inside the
  /// [start]..[end] slice of the whole animation. Each letter
  /// takes a short slice and overlaps the next one slightly,
  /// like a pen moving without lifting.
  double _letterProgress(int i, int count, double start, double end) {
    final span = (end - start) / count;
    final from = start + span * i;
    final to = from + span * 1.6;
    return Curves.easeOut
        .transform(((_c.value - from) / (to - from)).clamp(0.0, 1.0));
  }

  Widget _writingLine({
    required List<String> letters,
    required double start,
    required double end,
    required TextStyle style,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        for (var i = 0; i < letters.length; i++)
          Builder(builder: (context) {
            final p = _letterProgress(i, letters.length, start, end);
            // The letter lands like ink: fades in, settles down
            // from a slight rise, and straightens a touch.
            return Opacity(
              opacity: p,
              child: Transform.translate(
                offset: Offset(0, 7 * (1 - p)),
                child: Transform.rotate(
                  angle: -0.10 * (1 - p),
                  child: Transform.scale(
                    scale: 0.82 + 0.18 * p,
                    child: Text(letters[i], style: style),
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _finish,
      child: Scaffold(
        // Same deepened lavender/cream/lime background as the owner
        // home, so welcome -> splash -> home feels like one app.
        body: GlassBackground(
          child: SafeArea(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => Center(
                child: Transform.rotate(
                  angle: -0.03,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _writingLine(
                        letters: _welcomeLetters,
                        start: 0.02,
                        end: 0.46,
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
                        child: _writingLine(
                          letters: _shopClusters,
                          start: 0.48,
                          end: 0.94,
                          style: GoogleFonts.balooDa2(
                            fontSize: 54,
                            fontWeight: FontWeight.w800,
                            color: AppColors.emerald,
                            height: 1.15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
