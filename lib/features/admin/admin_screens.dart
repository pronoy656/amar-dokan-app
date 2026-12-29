import 'package:flutter/material.dart';
import '../../data/mock/mock_roles_data.dart';
import '../../theme/app_theme.dart';

/// Platform admin (Pronoy): all shops, totals, Pro vs Free, payments.
/// Mirrors the web /platform-admin dashboard, in the owner-home
/// design language: muted line over emeraldDark title, tinted glass
/// stat cards, lavender hero, SectionTitle accent bars, numStyle
/// amounts and radius-20 list rows. (Admin আরও reuses MoreScreen.)

/// Owner-home style header: muted line first, then the big title.
class _AdminHeader extends StatelessWidget {
  const _AdminHeader({required this.title, required this.subtitle});
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(subtitle,
          style: const TextStyle(
              color: AppColors.muted, fontWeight: FontWeight.w600)),
      Text(title,
          style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: AppColors.emeraldDark)),
    ]);
  }
}

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      children: [
        const _AdminHeader(
            title: 'প্ল্যাটফর্ম অ্যাডমিন', subtitle: 'সব দোকানের সারসংক্ষেপ'),
        const SizedBox(height: 16),
        Row(children: [
          _AdminStat('মোট দোকান', bn(128), Icons.storefront_outlined, AppColors.lime),
          const SizedBox(width: 14),
          _AdminStat('Pro দোকান', bn(34), Icons.workspace_premium_outlined, AppColors.yellowSoft),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _AdminStat('মোট বিক্রি (সব দোকান)', '৳৪২.৬ লাখ', Icons.trending_up_rounded, AppColors.lavender),
          const SizedBox(width: 14),
          _AdminStat('নতুন দোকান (৭ দিনে)', bn(11), Icons.fiber_new_outlined, AppColors.pinkSoft),
        ]),
        const SizedBox(height: 18),
        GlassCard(
          tint: AppColors.lavender,
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Pro বনাম Free',
                style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.emeraldDark)),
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
        const SizedBox(height: 18),
        const SectionTitle(title: 'সাম্প্রতিক পরিশোধ', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (var i = 0; i < mockAdminPayments.length; i++) ...[
          _PaymentRow(mockAdminPayments[i], i),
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
          tint: color,
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 19, color: AppColors.emeraldDark),
            ),
            const SizedBox(height: 10),
            Text(value, style: numStyle(size: 24, color: AppColors.emeraldDark)),
            Text(label,
                style: const TextStyle(fontSize: 13, color: AppColors.muted)),
          ]),
        ),
      );
}

/// List row like the owner-home recent dues: tinted initial avatar,
/// bold name, muted meta, readable amount on the right.
class _PaymentRow extends StatelessWidget {
  const _PaymentRow(this.p, this.index);
  final AdminPayment p;
  final int index;
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(children: [
        CircleAvatar(
          backgroundColor: [
            AppColors.yellowSoft,
            AppColors.lime,
            AppColors.lavender,
            AppColors.pinkSoft,
          ][index % 4],
          child: Text(p.shop.characters.first,
              style: numStyle(size: 16, color: AppColors.emeraldDark)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.shop, style: const TextStyle(fontWeight: FontWeight.w800)),
            Text('${p.method} · ${p.when}',
                style: const TextStyle(fontSize: 12.5, color: AppColors.muted)),
          ]),
        ),
        Text(taka(p.amount),
            style: numStyle(size: 16, color: AppColors.emerald)),
      ]),
    );
  }
}

class AdminShops extends StatelessWidget {
  const AdminShops({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 120),
      children: [
        const _AdminHeader(title: 'সব দোকান', subtitle: '১২৮টি দোকান নিবন্ধিত'),
        const SizedBox(height: 18),
        TextFormField(
          decoration: const InputDecoration(
              hintText: 'দোকান বা মালিক খুঁজুন',
              prefixIcon: Icon(Icons.search_rounded, color: AppColors.muted)),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'নিবন্ধিত দোকান', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (final shop in mockAdminShops) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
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
                      style: numStyle(
                          size: 13.5,
                          weight: FontWeight.w700,
                          color: AppColors.emerald)),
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
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.emeraldDark)),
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
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 120),
      children: [
        const _AdminHeader(
            title: 'পরিশোধ', subtitle: 'Pro সাবস্ক্রিপশন ও বাকি পরিশোধ'),
        const SizedBox(height: 18),
        // Lavender hero like the owner-home আজকের বিক্রি card.
        GlassCard(
          tint: AppColors.lavender,
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Text('এই মাসে Pro থেকে আয়',
                  style: TextStyle(
                      color: AppColors.emerald, fontWeight: FontWeight.w700)),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(999)),
                child: Text('${bn(34)}টি Pro',
                    style: const TextStyle(
                        color: AppColors.emeraldDark,
                        fontWeight: FontWeight.w800,
                        fontSize: 12)),
              ),
            ]),
            Text('৳১৬,৯৬৬',
                style: numStyle(size: 42, color: AppColors.emeraldDark)),
            const Text('৩৪টি Pro দোকান × ৳৪৯৯',
                style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
          ]),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'সাম্প্রতিক পরিশোধ', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (var i = 0; i < mockAdminPayments.length; i++) ...[
          _PaymentRow(mockAdminPayments[i], i),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
