import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Splash/onboarding: reference avatar artwork and text unchanged,
/// dressed in the owner-home design language (deepened lavender/
/// cream/lime background, emeraldDark headings, deep emerald pill).
/// 1) Shop — Manage · Track · Grow
/// 2) Your Shop — Now in Your Hand
/// 3) Smarter Shop — Better Business
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});
  final VoidCallback onDone;
  @override
  State<OnboardingScreen> createState() => _State();
}

class _Splash {
  const _Splash(this.image, this.title, this.subtitle, this.headline, this.body);
  final String image;
  final String title;
  final String subtitle;
  final String headline;
  final String body;
}

const _pages = <_Splash>[
  _Splash(
    'assets/splash/shop_splash_avatar_1.png',
    'Shop',
    'Manage • Track • Grow',
    'দোকানের হিসাব\nএখন একদম স্বচ্ছ কাঁচের মতো!',
    'প্রতিদিনের হিসাব এক নজরে।',
  ),
  _Splash(
    'assets/splash/shop_splash_avatar_2.png',
    'Your Shop',
    'Now in Your Hand',
    'আপনার দোকান\nএখন আপনার হাতে।',
    'যেকোনো সময়, যেকোনো জায়গা থেকে\nদোকানের হিসাব দেখুন ও পরিচালনা করুন।',
  ),
  _Splash(
    'assets/splash/shop_splash_avatar_3.png',
    'Smarter Shop',
    'Better Business',
    'স্মার্ট হন, এগিয়ে যান!',
    'সঠিক হিসাব, সঠিক সিদ্ধান্ত —\nআপনার ব্যবসাকে আরও বড় করুন।',
  ),
];

class _State extends State<OnboardingScreen> {
  final _c = PageController();
  int _page = 0;
  void _next() => _page == 2
      ? widget.onDone()
      : _c.nextPage(
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: Column(children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 8, 14, 0),
                child: TextButton(
                  onPressed: widget.onDone,
                  child: const Text('এড়িয়ে যান',
                      style: TextStyle(
                          color: AppColors.emerald,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _c,
                onPageChanged: (i) => setState(() => _page = i),
                children: [for (final p in _pages) _SplashPage(p)],
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < 3; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _page ? 26 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: i == _page
                        ? AppColors.emerald
                        : Colors.white.withValues(alpha: 0.75),
                    border: Border.all(
                        color: Colors.white.withValues(alpha: 0.9)),
                  ),
                ),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
              child: _PillButton(
                label: _page == 2 ? 'শুরু করুন' : 'পরবর্তী',
                onTap: _next,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Deep emerald gradient pill, same as the owner-home nav pill.
class _PillButton extends StatelessWidget {
  const _PillButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0E7A5F), AppColors.emerald, AppColors.emeraldDark],
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: AppColors.emerald.withValues(alpha: 0.38),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(label,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700)),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded,
                size: 20, color: Colors.white),
          ]),
        ),
      ),
    );
  }
}

class _SplashPage extends StatelessWidget {
  const _SplashPage(this.p);
  final _Splash p;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(children: [
        const SizedBox(height: 8),
        Text(p.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w900,
                color: AppColors.emeraldDark,
                letterSpacing: -0.5)),
        const SizedBox(height: 4),
        Text(p.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.muted)),
        Expanded(
          child: Image.asset(p.image, fit: BoxFit.contain),
        ),
        Text(p.headline,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 26,
                height: 1.35,
                fontWeight: FontWeight.w800,
                color: AppColors.emeraldDark)),
        const SizedBox(height: 10),
        Text(p.body,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 15.5, height: 1.5, color: AppColors.muted)),
        const SizedBox(height: 18),
      ]),
    );
  }
}
