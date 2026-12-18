import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

/// Premium onboarding: deep-emerald stage, layered shop / khata / dashboard
/// scenes built from real UI pieces (not plain icon circles), left-aligned
/// editorial type, segmented progress and a yellow pill CTA.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _titles = [
    'খাতা ছাড়াই\nদোকান, হিসাব\nএকদম পাক্কা',
    'বাকির খাতা\nআর কখনো\nভুল হবে না',
    'রাতে বসে\nসব হিসাব\nএক নজরে',
  ];
  static const _bodies = [
    'বিক্রি, স্টক আর বাকি — সব হিসাব এখন আপনার ফোনে, সুন্দর করে সাজানো।',
    'কার কত বাকি, কে কবে দিলো — বার্তাসহ সব এক জায়গায়।',
    'আজকের বিক্রি, মোট বাকি, কম স্টক — dashboard-এ পরিষ্কার ছবি।',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page == 2) {
      widget.onDone();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _page == 2;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0E7A5F), AppColors.emerald, Color(0xFF053B30)],
            stops: [0, 0.55, 1],
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              top: -120,
              right: -90,
              child: _Ring(size: 280, opacity: 0.10),
            ),
            const Positioned(
              bottom: 150,
              left: -130,
              child: _Ring(size: 300, opacity: 0.07),
            ),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 10, 16, 0),
                    child: Row(
                      children: [
                        const AppLogo(size: 38),
                        const SizedBox(width: 10),
                        const Text('আমার দোকান',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800)),
                        const Spacer(),
                        TextButton(
                          onPressed: widget.onDone,
                          child: const Text('এড়িয়ে যান',
                              style: TextStyle(
                                  color: Color(0xFFBFE3D6),
                                  fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
                    child: Row(
                      children: [
                        for (var i = 0; i < 3; i++) ...[
                          Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              height: 4,
                              decoration: BoxDecoration(
                                color: i <= _page
                                    ? AppColors.yellow
                                    : Colors.white.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                          if (i < 2) const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView(
                      controller: _controller,
                      onPageChanged: (i) => setState(() => _page = i),
                      children: const [
                        _ShopScene(),
                        _KhataScene(),
                        _DashboardScene(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(28, 0, 28, 0),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Column(
                        key: ValueKey(_page),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_titles[_page],
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 38,
                                  height: 1.18,
                                  fontWeight: FontWeight.w800)),
                          const SizedBox(height: 12),
                          Text(_bodies[_page],
                              style: const TextStyle(
                                  color: Color(0xFFCDEBDD),
                                  fontSize: 16,
                                  height: 1.5)),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 26, 24, 26),
                    child: SizedBox(
                      height: 60,
                      child: FilledButton(
                        onPressed: _next,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.yellow,
                          foregroundColor: const Color(0xFF3A2A00),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          textStyle: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w800),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(isLast ? 'শুরু করুন' : 'পরবর্তী'),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.opacity});
  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
            color: Colors.white.withValues(alpha: opacity), width: 44),
      ),
    );
  }
}

class _FloatChip extends StatelessWidget {
  const _FloatChip({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor = AppColors.emerald,
  });
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.muted, height: 1.1)),
              Text(value,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      height: 1.15)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Scene 1 — a little shopfront: striped awning, stocked shelves, counter,
/// with live sales / stock cards floating over it.
class _ShopScene extends StatelessWidget {
  const _ShopScene();

  static const _shelfColors = [
    Color(0xFFE4572E),
    Color(0xFFF6C453),
    Color(0xFF2A9D8F),
    Color(0xFF4361EE),
    Color(0xFF9B5DE5),
    Color(0xFFF15BB5),
  ];

  Widget _shelf(List<int> order) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final i in order)
              Container(
                width: 30,
                height: 42,
                decoration: BoxDecoration(
                  color: _shelfColors[i],
                  borderRadius: BorderRadius.circular(7),
                ),
                alignment: Alignment.topCenter,
                padding: const EdgeInsets.only(top: 7),
                child: Container(
                  width: 16,
                  height: 11,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Container(height: 7, color: const Color(0xFF8A5A33)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 320,
        height: 360,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 25,
              right: 25,
              top: 26,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(120), bottom: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      blurRadius: 30,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Striped awning with scalloped edge.
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(100)),
                      child: Row(
                        children: [
                          for (var i = 0; i < 8; i++)
                            Expanded(
                              child: Container(
                                height: 44,
                                color: i.isEven
                                    ? AppColors.emerald
                                    : AppColors.yellow,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < 8; i++)
                          Expanded(
                            child: Container(
                              height: 13,
                              decoration: BoxDecoration(
                                color: i.isEven
                                    ? AppColors.emerald
                                    : AppColors.yellow,
                                borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(13)),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _shelf(const [0, 1, 2, 3, 4, 5]),
                    const SizedBox(height: 16),
                    _shelf(const [3, 5, 1, 0, 2, 4]),
                    const SizedBox(height: 18),
                    Container(
                      height: 34,
                      decoration: BoxDecoration(
                        color: AppColors.emerald,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: const Text('রহিম স্টোর',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 15)),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: -6,
              bottom: 58,
              child: _FloatChip(
                icon: Icons.trending_up_rounded,
                label: 'আজকের বিক্রি',
                value: '৳১২,৪৫০',
              ),
            ),
            const Positioned(
              right: -2,
              top: 6,
              child: _FloatChip(
                icon: Icons.check_circle_rounded,
                label: 'স্টক',
                value: 'সব ঠিক আছে',
                iconColor: Color(0xFF2A9D8F),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Scene 2 — an open khata book with real rows, a due badge and a
/// reminder / payment card floating over it.
class _KhataScene extends StatelessWidget {
  const _KhataScene();

  Widget _row(String name, String amount, {bool due = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          CircleAvatar(
            radius: 13,
            backgroundColor: AppColors.lavender,
            child: Text(name.characters.first,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: AppColors.emeraldDark)),
          ),
          const SizedBox(width: 8),
          Expanded(
              child: Text(name,
                  style: const TextStyle(
                      fontSize: 13.5, fontWeight: FontWeight.w700))),
          Text(amount,
              style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: due ? AppColors.danger : AppColors.emerald)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 320,
        height: 360,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 12,
              right: 12,
              top: 44,
              child: Transform.rotate(
                angle: -0.035,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.22),
                        blurRadius: 30,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.menu_book_rounded,
                              color: AppColors.emerald, size: 22),
                          const SizedBox(width: 8),
                          const Text('বাকির খাতা',
                              style: TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w800)),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.pinkSoft,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text('মোট ৳৮,৩২০',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.danger)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _row('করিম মিয়া', '৳১,২০০', due: true),
                      const Divider(height: 1),
                      _row('সালমা বেগম', '৳৮৫০', due: true),
                      const Divider(height: 1),
                      _row('হাসান আলী', '৳২,৪০০', due: true),
                      const Divider(height: 1),
                      _row('রফিকুল ইসলাম', 'পরিশোধ ✓'),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(
              right: -4,
              top: 2,
              child: _FloatChip(
                icon: Icons.notifications_active_rounded,
                label: 'reminder পাঠানো হয়েছে',
                value: 'সালমা বেগম',
                iconColor: Color(0xFFE4572E),
              ),
            ),
            const Positioned(
              left: -4,
              bottom: 44,
              child: _FloatChip(
                icon: Icons.phone_android_rounded,
                label: 'বিকাশে পরিশোধ',
                value: '৳৫০০ পেয়েছেন',
                iconColor: Color(0xFFD6336C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Scene 3 — night dashboard: sales chart card with stat chips.
class _DashboardScene extends StatelessWidget {
  const _DashboardScene();

  @override
  Widget build(BuildContext context) {
    const bars = [0.35, 0.5, 0.42, 0.62, 0.55, 0.85, 0.7];
    return Center(
      child: SizedBox(
        width: 320,
        height: 360,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned(
              right: 18,
              top: 0,
              child: Icon(Icons.nightlight_round,
                  color: AppColors.yellow, size: 34),
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 52,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      blurRadius: 30,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('সপ্তাহের বিক্রি',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.muted)),
                    const SizedBox(height: 4),
                    const Text('৳৬৮,৯০০',
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 110,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (var i = 0; i < bars.length; i++) ...[
                            Expanded(
                              child: Container(
                                height: 110 * bars[i],
                                decoration: BoxDecoration(
                                  color: i == 5
                                      ? AppColors.emerald
                                      : AppColors.limeBar,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                            if (i < bars.length - 1)
                              const SizedBox(width: 9),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: -4,
              bottom: 40,
              child: _FloatChip(
                icon: Icons.account_balance_wallet_rounded,
                label: 'মোট বাকি',
                value: '৳৮,৩২০',
                iconColor: Color(0xFF7C5CD6),
              ),
            ),
            const Positioned(
              right: -2,
              bottom: 96,
              child: _FloatChip(
                icon: Icons.warning_amber_rounded,
                label: 'কম স্টক',
                value: '৫টি পণ্য',
                iconColor: Color(0xFFE4572E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
