import 'package:flutter/material.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';

/// Platform admin (Pronoy): all shops, totals, Pro vs Free, payments.
/// Mirrors the web /platform-admin dashboard.

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(
            title: 'প্ল্যাটফর্ম অ্যাডমিন', subtitle: 'সব দোকানের সারসংক্ষেপ'),
        const SizedBox(height: 20),
        Row(children: [
          _AdminStat('মোট দোকান', bn(128), Icons.storefront_outlined, AppColors.lime),
          const SizedBox(width: 12),
          _AdminStat('Pro দোকান', bn(34), Icons.workspace_premium_outlined, AppColors.yellowSoft),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _AdminStat('মোট বিক্রি (সব দোকান)', '৳৪২.৬ লাখ', Icons.trending_up_rounded, AppColors.lavender),
          const SizedBox(width: 12),
          _AdminStat('নতুন দোকান (৭ দিনে)', bn(11), Icons.fiber_new_outlined, AppColors.pinkSoft),
        ]),
        const SizedBox(height: 20),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Pro বনাম Free',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Row(children: [
                Expanded(
                    flex: 34,
                    child: Container(height: 16, color: AppColors.emerald)),
                Expanded(
                    flex: 94,
                    child: Container(height: 16, color: AppColors.limeBar)),
              ]),
            ),
            const SizedBox(height: 10),
            const Row(children: [
              Icon(Icons.circle, size: 10, color: AppColors.emerald),
              SizedBox(width: 6),
              Text('Pro ৩৪টি'),
              SizedBox(width: 18),
              Icon(Icons.circle, size: 10, color: AppColors.limeBarStrong),
              SizedBox(width: 6),
              Text('Free ৯৪টি'),
            ]),
          ]),
        ),
        const SizedBox(height: 20),
        const Text('সাম্প্রতিক পরিশোধ',
            style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        for (final p in mockAdminPayments) ...[
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.shop,
                      style: const TextStyle(
                          fontSize: 15.5, fontWeight: FontWeight.w700)),
                  Text('${p.method} · ${p.when}',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Text(taka(p.amount),
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.emerald)),
            ]),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _AdminStat extends StatelessWidget {
  const _AdminStat(this.label, this.value, this.icon, this.color);
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(
        child: GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 20, color: AppColors.emeraldDark),
            ),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(
                    fontSize: 21, fontWeight: FontWeight.w800)),
            Text(label,
                style: const TextStyle(fontSize: 13, color: AppColors.muted)),
          ]),
        ),
      );
}

class AdminShops extends StatelessWidget {
  const AdminShops({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(title: 'সব দোকান', subtitle: '১২৮টি দোকান নিবন্ধিত'),
        const SizedBox(height: 18),
        TextFormField(
          decoration: const InputDecoration(
              hintText: 'দোকান বা মালিক খুঁজুন',
              prefixIcon: Icon(Icons.search_rounded)),
        ),
        const SizedBox(height: 16),
        for (final shop in mockAdminShops) ...[
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    color: shop.plan == 'Pro'
                        ? AppColors.yellowSoft
                        : AppColors.lime,
                    borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.storefront_outlined,
                    color: AppColors.emeraldDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(shop.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800)),
                  Text('${shop.owner} · ${shop.area}',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                  Text('মোট বিক্রি ${taka(shop.sales)}',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: shop.plan == 'Pro'
                        ? AppColors.yellow
                        : Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(999)),
                child: Text(shop.plan,
                    style: const TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.w800)),
              ),
            ]),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class AdminPayments extends StatelessWidget {
  const AdminPayments({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(
            title: 'পরিশোধ', subtitle: 'Pro সাবস্ক্রিপশন ও বাকি পরিশোধ'),
        const SizedBox(height: 20),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('এই মাসে Pro থেকে আয়',
                style: TextStyle(fontSize: 14, color: AppColors.muted)),
            const SizedBox(height: 4),
            const Text('৳১৬,৯৬৬',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.emerald)),
            const Text('৩৪টি Pro দোকান × ৳৪৯৯',
                style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
          ]),
        ),
        const SizedBox(height: 16),
        for (final p in mockAdminPayments) ...[
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(13)),
                child: const Icon(Icons.payments_outlined,
                    color: AppColors.emeraldDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.shop,
                      style: const TextStyle(
                          fontSize: 15.5, fontWeight: FontWeight.w700)),
                  Text('${p.method} · ${p.when}',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Text(taka(p.amount),
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800)),
            ]),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
