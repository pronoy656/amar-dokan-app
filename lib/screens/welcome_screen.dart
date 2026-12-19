import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/shopkeeper_avatar.dart';

/// Animated welcome shown before the splash screens.
/// Logo pops in, avatar rises, tagline fades word by word,
/// then it automatically moves on to the splash flow.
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

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1600))
      ..forward();
    _timer = Timer(const Duration(milliseconds: 2600), _finish);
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

  Animation<double> _seg(double a, double b) => CurvedAnimation(
      parent: _c, curve: Interval(a, b, curve: Curves.easeOutCubic));

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _finish,
      child: Scaffold(
        body: GlassBackground(
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: Tween(begin: 0.6, end: 1.0).animate(
                        CurvedAnimation(parent: _c, curve: const Interval(0, 0.45, curve: Curves.elasticOut))),
                    child: FadeTransition(
                      opacity: _seg(0, 0.3),
                      child: const AppLogo(size: 92),
                    ),
                  ),
                  const SizedBox(height: 26),
                  FadeTransition(
                    opacity: _seg(0.25, 0.55),
                    child: SlideTransition(
                      position: Tween(begin: const Offset(0, 0.35), end: Offset.zero)
                          .animate(_seg(0.25, 0.6)),
                      child: const Text('আমার দোকান',
                          style: TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.w800,
                              color: AppColors.emeraldDark)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FadeTransition(
                    opacity: _seg(0.45, 0.75),
                    child: const Text('খাতা ছাড়াই দোকান চলছে!',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.muted)),
                  ),
                  const SizedBox(height: 34),
                  FadeTransition(
                    opacity: _seg(0.55, 0.9),
                    child: SlideTransition(
                      position: Tween(begin: const Offset(0, 0.25), end: Offset.zero)
                          .animate(_seg(0.55, 0.95)),
                      child: const ShopkeeperAvatar(size: 150, pose: AvatarPose.wave),
                    ),
                  ),
                  const SizedBox(height: 40),
                  FadeTransition(
                    opacity: _seg(0.75, 1),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < 3; i++)
                          AnimatedBuilder(
                            animation: _c,
                            builder: (_, __) {
                              final t = ((_c.value * 3) - i).clamp(0.0, 1.0);
                              return Container(
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                width: 8 + 14 * t,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Color.lerp(const Color(0xFFD9CFF5),
                                      AppColors.emerald, t),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
