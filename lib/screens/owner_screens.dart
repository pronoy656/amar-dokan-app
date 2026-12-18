import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';

/// Owner extra screens reached from আরও: expenses, reports, invoices.
/// Staff sees invoices too, but no delete actions anywhere for staff.

class SubScreen extends StatelessWidget {
  const SubScreen({super.key, required this.title, required this.child, this.action});
  final String title;
  final Widget child;
  final Widget? action;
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
                    child: Text(title,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w800))),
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
      action: FilledButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add_rounded, size: 18),
        label: const Text('খরচ যোগ'),
        style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
      ),
      child: Column(children: [
        GlassCard(
          child: Row(children: [
            const Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('এই মাসের মোট খরচ',
                    style: TextStyle(fontSize: 14, color: AppColors.muted)),
                SizedBox(height: 4),
                Text('৳১৪,৭৩০',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
              ]),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: AppColors.pinkSoft,
                  borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.receipt_long_outlined,
                  color: AppColors.danger),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        for (final e in mockExpenses) ...[
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(e.title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  Text('${e.category} · ${e.when}',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Text('-${taka(e.amount)}',
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.danger)),
            ]),
          ),
          const SizedBox(height: 10),
        ],
        Text('মোট ${taka(total)} · মালিক চাইলে খরচ মুছতে পারবেন',
            style: const TextStyle(fontSize: 13, color: AppColors.muted)),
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
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          _Stat('মোট বিক্রি', taka(68250), AppColors.lime),
          const SizedBox(width: 12),
          _Stat('লাভ (আনুমানিক)', taka(12480), AppColors.yellowSoft),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _Stat('মোট বাকি', taka(2820), AppColors.pinkSoft),
          const SizedBox(width: 12),
          _Stat('মোট খরচ', taka(14730), AppColors.lavender),
        ]),
        const SizedBox(height: 16),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('সপ্তাহের বিক্রি',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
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
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [AppColors.limeBarStrong, AppColors.limeBar],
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
        const SizedBox(height: 16),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('সবচেয়ে বেশি বিক্রি হওয়া পণ্য',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            for (final (name, qty) in [
              ('চাল (মিনিকেট)', '১৮৬ কেজি'),
              ('সয়াবিন তেল ১ লিটার', '৯৪ বোতল'),
              ('চিনি', '৭২ কেজি'),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  Expanded(child: Text(name, style: const TextStyle(fontSize: 15))),
                  Text(qty,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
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
  const _Stat(this.label, this.value, this.color);
  final String label;
  final String value;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(
        child: GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                    color: color, borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 10),
            Text(value,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w800)),
            Text(label,
                style: const TextStyle(fontSize: 13, color: AppColors.muted)),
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
      child: Column(children: [
        for (final inv in mockInvoices) ...[
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                    color: AppColors.lavender,
                    borderRadius: BorderRadius.circular(13)),
                child: const Icon(Icons.receipt_outlined,
                    color: AppColors.emeraldDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(bn(inv.no),
                      style: const TextStyle(
                          fontSize: 15.5, fontWeight: FontWeight.w800)),
                  Text(inv.customer,
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(taka(inv.amount),
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w800)),
                Text(inv.status,
                    style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: inv.status == 'পরিশোধিত'
                            ? AppColors.emerald
                            : AppColors.danger)),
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
