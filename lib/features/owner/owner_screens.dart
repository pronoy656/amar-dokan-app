import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';
import '../../data/mock/mock_roles_data.dart';
import '../../theme/app_theme.dart';

/// Owner extra screens reached from আরও: expenses, reports, invoices.
/// Staff sees invoices too, but no delete actions anywhere for staff.

class SubScreen extends StatelessWidget {
  const SubScreen(
      {super.key, required this.title, required this.child, this.action, this.subtitle});
  final String title;
  final Widget child;
  final Widget? action;
  final String? subtitle;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 40),
            children: [
              Row(children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.65)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppColors.emeraldDark)),
                      if (subtitle != null)
                        Text(subtitle!,
                            style: const TextStyle(
                                fontSize: 13, color: AppColors.muted)),
                    ],
                  ),
                ),
                if (action != null) action!,
              ]),
              const SizedBox(height: 20),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final total = mockExpenses.fold<double>(0, (s, e) => s + e.amount);
    return SubScreen(
      title: 'খরচ',
      subtitle: 'দোকানের সব খরচ এক জায়গায়',
      action: FilledButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add_rounded, size: 18),
        label: const Text('খরচ যোগ'),
        style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        GlassCard(
          tint: AppColors.pinkSoft,
          padding: const EdgeInsets.all(20),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('এই মাসের মোট খরচ',
                    style: TextStyle(
                        fontSize: 14,
                        color: AppColors.muted,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(taka(total),
                    style: numStyle(size: 34, color: AppColors.danger)),
              ]),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.receipt_long_outlined,
                  color: AppColors.danger),
            ),
          ]),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'সাম্প্রতিক খরচ', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (var i = 0; i < mockExpenses.length; i++) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const [
                    AppColors.yellowSoft,
                    AppColors.lime,
                    AppColors.lavender,
                    AppColors.pinkSoft,
                  ][i % 4],
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.wallet_outlined,
                    color: AppColors.emeraldDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(mockExpenses[i].title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  Text('${mockExpenses[i].category} · ${mockExpenses[i].when}',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Text('-${taka(mockExpenses[i].amount)}',
                  style: numStyle(size: 16, color: AppColors.danger)),
            ]),
          ),
          const SizedBox(height: 10),
        ],
        Text('মোট ${taka(total)} · মালিক চাইলে খরচ মুছতে পারবেন',
            style: numStyle(
                size: 13, color: AppColors.muted, weight: FontWeight.w700)),
      ]),
    );
  }
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final maxSales =
        mockWeeklySales.reduce((a, b) => a > b ? a : b);
    return SubScreen(
      title: 'রিপোর্ট',
      subtitle: 'বিক্রি, লাভ আর খরচের সারসংক্ষেপ',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'সময়কাল'),
        const SizedBox(height: 12),
        Wrap(spacing: 8, children: [
          for (final (label, active) in [
            ('আজ', false),
            ('৭ দিন', true),
            ('৩০ দিন', false),
            ('এই মাস', false),
          ])
            Chip(
              label: Text(label),
              backgroundColor:
                  active ? AppColors.emerald : Colors.white.withValues(alpha: 0.6),
              labelStyle: TextStyle(
                  color: active ? Colors.white : AppColors.ink,
                  fontWeight: FontWeight.w700),
              side: BorderSide.none,
            ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          _Stat('মোট বিক্রি', taka(68250), AppColors.lime, Icons.point_of_sale_outlined),
          const SizedBox(width: 12),
          _Stat('লাভ (আনুমানিক)', taka(12480), AppColors.yellowSoft, Icons.trending_up_rounded),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _Stat('মোট বাকি', taka(2820), AppColors.pinkSoft, Icons.menu_book_outlined),
          const SizedBox(width: 12),
          _Stat('মোট খরচ', taka(14730), AppColors.lavender, Icons.wallet_outlined),
        ]),
        const SizedBox(height: 22),
        const SectionTitle(title: 'সপ্তাহের বিক্রি', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        GlassCard(
          tint: AppColors.lavender,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              height: 130,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < mockWeeklySales.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Container(
                          height: 130 * mockWeeklySales[i] / maxSales,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: mockWeeklySales[i] == maxSales
                                  ? [AppColors.emerald, AppColors.limeBarStrong]
                                  : [const Color(0xFFD8F0BC), const Color(0xFFB9E28E)],
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('শনি'), Text('রবি'), Text('সোম'), Text('মঙ্গল'),
                Text('বুধ'), Text('বৃহঃ'), Text('শুক্র'),
              ],
            ),
          ]),
        ),
        const SizedBox(height: 22),
        const SectionTitle(
            title: 'সবচেয়ে বেশি বিক্রি হওয়া পণ্য', accent: Color(0xFF0B6350)),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final (name, qty) in [
              ('চাল (মিনিকেট)', '১৮৬ কেজি'),
              ('সয়াবিন তেল ১ লিটার', '৯৪ বোতল'),
              ('চিনি', '৭২ কেজি'),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  Expanded(child: Text(name, style: const TextStyle(fontSize: 15))),
                  Text(qty, style: numStyle(size: 15)),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.download_outlined),
          label: const Text('CSV ডাউনলোড করুন'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(54),
            foregroundColor: AppColors.emeraldDark,
            side: const BorderSide(color: AppColors.emerald),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.color, this.icon);
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Expanded(
        child: GlassCard(
          tint: color,
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(11)),
                child: Icon(icon, size: 20, color: AppColors.emeraldDark)),
            const SizedBox(height: 10),
            Text(value, style: numStyle(size: 21, color: AppColors.emeraldDark)),
            Text(label,
                style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.muted,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SubScreen(
      title: 'ইনভয়েস',
      subtitle: 'সাম্প্রতিক বিক্রির রসিদ',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'সাম্প্রতিক ইনভয়েস'),
        const SizedBox(height: 12),
        for (var i = 0; i < mockInvoices.length; i++) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                    color: const [
                      AppColors.lavender,
                      AppColors.lime,
                      AppColors.yellowSoft,
                      AppColors.pinkSoft,
                    ][i % 4],
                    borderRadius: BorderRadius.circular(13)),
                child: const Icon(Icons.receipt_outlined,
                    color: AppColors.emeraldDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(bn(mockInvoices[i].no),
                      style: numStyle(size: 15.5)),
                  Text(mockInvoices[i].customer,
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(taka(mockInvoices[i].amount),
                    style: numStyle(size: 16, color: AppColors.emeraldDark)),
                const SizedBox(height: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: mockInvoices[i].status == 'পরিশোধিত'
                        ? AppColors.lime
                        : AppColors.pinkSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(mockInvoices[i].status,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: mockInvoices[i].status == 'পরিশোধিত'
                              ? AppColors.emeraldDark
                              : AppColors.danger)),
                ),
              ]),
            ]),
          ),
          const SizedBox(height: 10),
        ],
        const Text('ইনভয়েসে চাপ দিলে প্রিন্ট / PDF দেখা যাবে',
            style: TextStyle(fontSize: 13, color: AppColors.muted)),
      ]),
    );
  }
}
