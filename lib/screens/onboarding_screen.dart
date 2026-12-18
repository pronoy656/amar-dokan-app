import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class _Page {
  const _Page({
    required this.title,
    required this.body,
    required this.accent,
    required this.icon,
    this.isWelcome = false,
  });
  final String title;
  final String body;
  final Color accent;
  final IconData icon;
  final bool isWelcome;
}

const _pages = <_Page>[
  _Page(
    title: 'আমার দোকানে\nস্বাগতম',
    body: 'দোকানের হিসাব এখন একদম সহজ —\nখাতা ছাড়াই সব হিসাব ফোনে।',
    accent: AppColors.lime,
    icon: Icons.storefront_rounded,
    isWelcome: true,
  ),
  _Page(
    title: 'বাকির খাতা\nআর ভুল হবে না',
    body: 'কার কত বাকি, কে কবে দিলো —\nসব এক নজরে, reminderসহ।',
    accent: AppColors.lavender,
    icon: Icons.menu_book_rounded,
  ),
  _Page(
    title: 'রাতে বসে\nসব হিসাব একসাথে',
    body: 'আজকের বিক্রি, মোট বাকি, কম স্টক —\ndashboard আর report-এ পরিষ্কার।',
    accent: AppColors.yellowSoft,
    icon: Icons.bar_chart_rounded,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page == _pages.length - 1) {
      widget.onDone();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _page == _pages.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.onDone,
                child: const Text('এড়িয়ে যান',
                    style: TextStyle(
                        color: AppColors.muted, fontWeight: FontWeight.w700)),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) {
                  final page = _pages[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 210,
                          height: 210,
                          decoration: BoxDecoration(
                            color: page.accent,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: page.isWelcome
                              ? const AppLogo(size: 112)
                              : Icon(page.icon,
                                  size: 96, color: AppColors.emerald),
                        ),
                        const SizedBox(height: 44),
                        Text(page.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 30,
                                height: 1.25,
                                fontWeight: FontWeight.w800)),
                        const SizedBox(height: 14),
                        Text(page.body,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 16,
                                height: 1.5,
                                color: AppColors.muted)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pages.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 26 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? AppColors.emerald
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
              child: FilledButton(
                onPressed: _next,
                child: Text(isLast ? 'শুরু করুন' : 'পরবর্তী'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
