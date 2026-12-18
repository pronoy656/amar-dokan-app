import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final maxSale = mockWeeklySales.reduce((a, b) => a > b ? a : b);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        const Text('স্বাগতম, রহিম স্টোর',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
        const Text('আজকের হিসাব এক নজরে',
            style: TextStyle(color: AppColors.muted)),
        const SizedBox(height: 20),
        Row(children: [
          _StatCard(title: 'আজকের বিক্রি', value: taka(12450), color: const Color(0xFFFFF3C4)),
          const SizedBox(width: 12),
          _StatCard(title: 'মোট বাকি', value: taka(8320), color: AppColors.lavender),
        ]),
        const SizedBox(height: 12),
        Card(
          color: AppColors.lime,
          child: ListTile(
            leading: const Icon(Icons.warning_amber_rounded, color: AppColors.danger),
            title: const Text('কম স্টক: ২টি পণ্য',
                style: TextStyle(fontWeight: FontWeight.w800)),
            subtitle: const Text('সয়াবিন তেল ও লবণ শেষ হওয়ার পথে'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 20),
        const Text('সপ্তাহের বিক্রি',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < mockWeeklySales.length; i++)
                  Expanded(
                    child: Column(children: [
                      Container(
                        height: 24 + 96 * (mockWeeklySales[i] / maxSale),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: i == 5 ? AppColors.emerald : const Color(0xFFBFE3A8),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(['শনি', 'রবি', 'সোম', 'মঙ্গল', 'বুধ', 'বৃহঃ', 'শুক্র'][i],
                          style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                    ]),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text('সাম্প্রতিক বাকি',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        for (final due in mockDues.take(3))
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.lavender,
                child: Text(due.name.characters.first,
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              title: Text(due.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(due.lastPurchase),
              trailing: Text(taka(due.due),
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.title, required this.value, required this.color});
  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: AppColors.muted)),
              const SizedBox(height: 6),
              Text(value,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }
}
