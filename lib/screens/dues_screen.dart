import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class DuesScreen extends StatelessWidget {
  const DuesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = mockDues.fold<double>(0, (s, d) => s + d.due);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Card(
          color: AppColors.emerald,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('মোট বাকি',
                    style: TextStyle(color: Colors.white70, fontSize: 15)),
                Text(taka(total),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w800)),
                Text('${mockDues.length} জন ক্রেতার কাছে',
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (final due in mockDues)
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: AppColors.lavender,
                child: Text(due.name.characters.first,
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              title: Text(due.name,
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text('${due.phone} • শেষ কেনাকাটা ${due.lastPurchase}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(taka(due.due),
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w800)),
                  const Text('বাকি', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                ],
              ),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${due.name}-এর বিস্তারিত (নমুনা)')),
              ),
            ),
          ),
      ],
    );
  }
}
