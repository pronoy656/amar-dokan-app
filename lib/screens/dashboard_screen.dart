import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final maxSale = mockWeeklySales.reduce((a, b) => a > b ? a : b);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(
            title: 'স্বাগতম, রহিম স্টোর', subtitle: 'আজকের হিসাব এক নজরে'),
        const SizedBox(height: 20),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _StatCard(
                title: 'আজকের বিক্রি',
                value: '৳১২,৪৫০',
                color: AppColors.yellowSoft),
            SizedBox(width: 10),
            _StatCard(
                title: 'মোট বাকি',
                value: '৳৮,৩২০',
                color: AppColors.lavender),
            SizedBox(width: 10),
            _StatCard(
                title: 'কম স্টক', value: '২টি পণ্য', color: AppColors.lime),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('সপ্তাহের বিক্রি',
                    style:
                        TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < mockWeeklySales.length; i++)
                      Expanded(
                        child: Column(children: [
                          Container(
                            height: 30 + 82 * (mockWeeklySales[i] / maxSale),
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: i == 5
                                  ? AppColors.limeBarStrong
                                  : AppColors.limeBar,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                              ['শনি', 'রবি', 'সোম', 'মঙ্গল', 'বুধ', 'বৃহঃ', 'শুক্র'][i],
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.muted)),
                        ]),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: AppColors.pinkSoft,
          child: const Padding(
            padding: EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('কম স্টক: ২টি পণ্য',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.danger)),
                SizedBox(height: 4),
                Text('সয়াবিন তেল ও লবণ শেষ হওয়ার পথে',
                    style: TextStyle(color: AppColors.muted)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('সাম্প্রতিক বাকি',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        for (final due in mockDues.take(3)) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.lavender,
                    child: Text(due.name.characters.first,
                        style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.emeraldDark)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(due.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                  Text(taka(due.due),
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(
      {required this.title, required this.value, required this.color});
  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 16, 10, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.muted)),
              const SizedBox(height: 8),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(value,
                    style: const TextStyle(
                        fontSize: 21, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
