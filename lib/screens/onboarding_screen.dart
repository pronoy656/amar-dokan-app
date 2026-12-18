import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/shopkeeper_avatar.dart';

/// Splash/onboarding: Variant B glass in website colours.
/// 1) logo + avatar + tagline (no floating chips)  2) shopkeeper at his
/// shop, phone in hand  3) baki khata
/// Then to the login screen (shopkeeper or customer door).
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
      : _c.nextPage(duration: const Duration(milliseconds: 420), curve: Curves.easeOutCubic);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GlassCard(
                  radius: 999,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const AppLogo(size: 22),
                    const SizedBox(width: 8),
                    Text('আমার দোকান', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.emeraldDark)),
                  ]),
                ),
                TextButton(
                  onPressed: widget.onDone,
                  child: const Text('এড়িয়ে যান', style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700)),
                ),
              ]),
            ),
            Expanded(
              child: PageView(
                controller: _c,
                onPageChanged: (i) => setState(() => _page = i),
                children: const [_Welcome(), _ShopDay(), _Baki()],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 26),
              child: Row(children: [
                for (var i = 0; i < 3; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(right: 6),
                    width: i == _page ? 26 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page ? AppColors.emerald : AppColors.emerald.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                const Spacer(),
                FilledButton(
                  onPressed: _next,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(176, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(_page == 2 ? 'ড্যাশবোর্ডে যান' : 'পরবর্তী'),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ]),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

Widget _headline(String title, String sub) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 34, height: 1.18, fontWeight: FontWeight.w800, color: AppColors.emeraldDark)),
        const SizedBox(height: 10),
        Text(sub, style: const TextStyle(fontSize: 16, height: 1.45, color: AppColors.muted)),
      ],
    );

class _Welcome extends StatelessWidget {
  const _Welcome();
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          GlassCard(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
            child: Column(children: [
              const AppLogo(size: 76),
              const SizedBox(height: 10),
              const Text('আমার দোকান', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.emeraldDark)),
              const Text('খাতা ছাড়াই দোকান চলছে!', style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w600)),
              const ShopkeeperAvatar(size: 190, pose: AvatarPose.wave),
            ]),
          ),
          const SizedBox(height: 26),
          _headline('দোকানের হিসাব,\nএখন কাচের মতো স্বচ্ছ।', 'বিক্রি, বাকি আর স্টক — সব এক জায়গায়, যেকোনো জায়গা থেকে।'),
        ]),
      );
}

/// Splash 2: no graph card first — the shopkeeper himself, standing in
/// front of his shop shelves with the phone in his hand. The person
/// comes before the numbers; the dashboard shows them right after.
class _ShopDay extends StatelessWidget {
  const _ShopDay();
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          GlassCard(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Column(children: [
              const _Awning(),
              const SizedBox(height: 14),
              const _Shelf(),
              const ShopkeeperAvatar(size: 216, pose: AvatarPose.chart),
              Container(
                height: 14,
                decoration: const BoxDecoration(
                  color: AppColors.emerald,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 26),
          _headline('আপনার দোকান,\nএখন আপনার হাতে।',
              'সকালে দোকান খুলেই ফোনে দেখুন — আজকের বিক্রি, কার বাকি, কোন পণ্য কমছে।'),
        ]),
      );
}

/// Striped shop awning, same cream/yellow as the logo.
class _Awning extends StatelessWidget {
  const _Awning();
  @override
  Widget build(BuildContext context) => Row(children: [
        for (var i = 0; i < 7; i++)
          Expanded(
            child: Container(
              height: 16,
              decoration: BoxDecoration(
                color: i.isEven ? AppColors.yellow : Colors.white.withValues(alpha: 0.9),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(9)),
              ),
            ),
          ),
      ]);
}

/// One quiet shelf of jars behind the shopkeeper — a shop, not a chart.
class _Shelf extends StatelessWidget {
  const _Shelf();
  @override
  Widget build(BuildContext context) {
    const jars = [AppColors.yellowSoft, AppColors.lime, AppColors.lavender, AppColors.pinkSoft, AppColors.yellowSoft];
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (var i = 0; i < jars.length; i++)
          Container(
            width: 34,
            height: 38.0 + (i % 3) * 8,
            decoration: BoxDecoration(
              color: jars[i].withValues(alpha: 0.9),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
            ),
          ),
      ]),
      Container(height: 5, decoration: BoxDecoration(color: AppColors.emerald.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(4))),
    ]);
  }
}

class _Baki extends StatelessWidget {
  const _Baki();
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(clipBehavior: Clip.none, children: [
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Text('বাকির খাতা', style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.yellowSoft, borderRadius: BorderRadius.circular(999)),
                    child: Text('মোট ${taka(8320)}', style: const TextStyle(color: Color(0xFFB7791F), fontWeight: FontWeight.w800, fontSize: 12)),
                  ),
                ]),
                const SizedBox(height: 14),
                _due('র', 'রহিম উদ্দিন', '২ দিন আগে', 1250, AppColors.yellowSoft),
                const SizedBox(height: 10),
                _due('ক', 'করিম শেখ', 'আজ সকালে', 840, AppColors.lime),
                const SizedBox(height: 10),
                _due('স', 'সালমা বেগম', 'গতকাল', 420, AppColors.lavender),
              ]),
            ),
            const Positioned(left: -4, bottom: -54, child: ShopkeeperAvatar(size: 104, pose: AvatarPose.khata)),
          ]),
          const SizedBox(height: 54),
          _headline('বাকি আর ভুল\nহবে না।', 'কার কত বাকি, কবে দিলো — খাতার বদলে এখন অ্যাপেই সব হিসাব।'),
        ]),
      );
}

Widget _due(String initial, String name, String when, double amount, Color bg) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
      ),
      child: Row(children: [
        CircleAvatar(backgroundColor: bg, child: Text(initial, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.emeraldDark))),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.w800)),
            Text(when, style: const TextStyle(fontSize: 12.5, color: AppColors.muted)),
          ]),
        ),
        Text(taka(amount), style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.danger)),
      ]),
    );
