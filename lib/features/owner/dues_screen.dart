import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';
import '../../theme/app_theme.dart';

class DuesScreen extends StatelessWidget {
  const DuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = mockDues.fold<double>(0, (s, d) => s + d.due);
    const tints = [
      AppColors.yellowSoft,
      AppColors.lime,
      AppColors.lavender,
      AppColors.pinkSoft,
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(title: 'বাকির খাতা'),
        const SizedBox(height: 18),
        GlassCard(
          tint: AppColors.pinkSoft,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('মোট বাকি',
                  style: TextStyle(
                      color: AppColors.muted, fontWeight: FontWeight.w700)),
              Text(taka(total),
                  style: numStyle(size: 38, color: AppColors.danger)),
              Text('${bn(mockDues.length)} জন ক্রেতার কাছে বাকি আছে',
                  style: numStyle(
                      size: 13,
                      color: AppColors.muted,
                      weight: FontWeight.w700)),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'ক্রেতাদের বাকি', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (var i = 0; i < mockDues.length; i++) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text('${mockDues[i].name}-এর বিস্তারিত (নমুনা)')),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: tints[i % tints.length],
                    child: Text(mockDues[i].name.characters.first,
                        style:
                            numStyle(size: 17, color: AppColors.emeraldDark)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(mockDues[i].name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 3),
                        Text(
                          bn(mockDues[i].phone),
                          maxLines: 1,
                          style: numStyle(
                              size: 12.5,
                              color: AppColors.muted,
                              weight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(taka(mockDues[i].due),
                          style: numStyle(size: 17, color: AppColors.danger)),
                      Text('শেষ কেনাকাটা ${mockDues[i].lastPurchase}',
                          style: const TextStyle(
                              fontSize: 11.5, color: AppColors.muted)),
                    ],
                  ),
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
