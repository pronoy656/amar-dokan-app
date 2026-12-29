import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/illustrations/shopkeeper_avatar.dart';
import '../../widgets/illustrations/village_scene.dart' show dayGreeting, dayPartNow;

/// Dashboard: Variant B glass cards/chart in website colours.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final totalDue = mockDues.fold<double>(0, (s, d) => s + d.due);
    final lowStock = mockProducts.where((p) => p.isLowStock).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(dayGreeting(dayPartNow()), style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w600)),
              Text('ডেমো জেনারেল স্টোর',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppColors.emeraldDark)),
            ]),
          ),
          GlassCard(
            radius: 999,
            padding: const EdgeInsets.all(4),
            child: const ShopkeeperAvatar(size: 48, pose: AvatarPose.wave),
          ),
        ]),
        const SizedBox(height: 18),
        GlassCard(
          tint: AppColors.lavender,
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Text('আজকের বিক্রি', style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w700)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.lime, borderRadius: BorderRadius.circular(999)),
                child: Text('+${bn(18)}%', style: numStyle(size: 12, color: AppColors.emeraldDark)),
              ),
            ]),
            Text(taka(12450), style: numStyle(size: 42, color: AppColors.emeraldDark)),
            const SizedBox(height: 10),
            const _WeekBars(),
          ]),
        ),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(
            child: GlassCard(
              tint: AppColors.pinkSoft,
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('মোট বাকি', style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w600)),
                Text(taka(totalDue), style: numStyle(size: 26, color: AppColors.danger)),
                Text('${bn(mockDues.length)} জন ক্রেতা', style: numStyle(size: 12.5, color: AppColors.muted, weight: FontWeight.w700)),
              ]),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: GlassCard(
              tint: AppColors.lime,
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('কম স্টক', style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w600)),
                Text('${bn(lowStock.length)}টি পণ্য', style: numStyle(size: 26, color: AppColors.emeraldDark)),
                Text(lowStock.map((p) => p.name.split(' ').first).join(', '),
                    style: const TextStyle(fontSize: 12.5, color: AppColors.muted), maxLines: 1, overflow: TextOverflow.ellipsis),
              ]),
            ),
          ),
        ]),
        const SizedBox(height: 22),
        const SectionTitle(title: 'সাম্প্রতিক বাকি', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (var i = 0; i < mockDues.length; i++) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(children: [
              CircleAvatar(
                backgroundColor: [AppColors.yellowSoft, AppColors.lime, AppColors.lavender, AppColors.pinkSoft][i % 4],
                child: Text(mockDues[i].name.characters.first,
                    style: numStyle(size: 16, color: AppColors.emeraldDark)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(mockDues[i].name, style: const TextStyle(fontWeight: FontWeight.w800)),
                  Text(mockDues[i].lastPurchase, style: const TextStyle(fontSize: 12.5, color: AppColors.muted)),
                ]),
              ),
              Text(taka(mockDues[i].due), style: numStyle(size: 16, color: AppColors.danger)),
            ]),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _WeekBars extends StatelessWidget {
  const _WeekBars();
  @override
  Widget build(BuildContext context) {
    const days = ['শনি', 'রবি', 'সোম', 'মঙ্গল', 'বুধ', 'বৃহঃ', 'আজ'];
    final max = mockWeeklySales.reduce((a, b) => a > b ? a : b);
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      for (var i = 0; i < mockWeeklySales.length; i++)
        Expanded(
          child: Column(children: [
            Container(
              height: 24 + 58 * (mockWeeklySales[i] / max),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: i == mockWeeklySales.length - 2
                      ? [AppColors.emerald, AppColors.limeBarStrong]
                      : [const Color(0xFFD8F0BC), const Color(0xFFB9E28E)],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(height: 6),
            Text(days[i], style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ]),
        ),
    ]);
  }
}
