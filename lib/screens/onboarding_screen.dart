import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Splash/onboarding: three panels exactly as the reference design
/// (same avatar, same text, same colours) — cropped panel artwork
/// fills each screen, with skip and next controls overlaid.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});
  final VoidCallback onDone;
  @override
  State<OnboardingScreen> createState() => _State();
}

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
      backgroundColor: const Color(0xFFF7EFE3),
      body: Stack(children: [
        Column(children: [
          Expanded(child: PageView(
          controller: _c,
          onPageChanged: (i) => setState(() => _page = i),
          children: [
            for (var i = 1; i <= 3; i++)
              Image.asset('assets/splash/splash-$i.png',
                  fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          ],
          )),
          const SizedBox(height: 86),
        ]),
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 10, 18, 0),
              child: TextButton(
                onPressed: widget.onDone,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.75),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999)),
                ),
                child: const Text('এড়িয়ে যান',
                    style: TextStyle(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w700)),
              ),
            ),
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _next,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF6C3CE9),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(_page == 2 ? 'শুরু করুন' : 'পরবর্তী'),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
