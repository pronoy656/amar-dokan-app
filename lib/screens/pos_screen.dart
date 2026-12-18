import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class PosScreen extends StatefulWidget {
  const PosScreen({super.key});

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  final Map<String, int> _cart = {};

  double get _total => mockProducts.fold(
        0,
        (sum, p) => sum + p.price * (_cart[p.id] ?? 0),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemCount: mockProducts.length,
            itemBuilder: (context, i) {
              final p = mockProducts[i];
              final qty = _cart[p.id] ?? 0;
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => setState(() => _cart[p.id] = qty + 1),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w800)),
                        const Spacer(),
                        Text('${taka(p.price)} / ${p.unit}',
                            style: const TextStyle(color: AppColors.muted)),
                        const SizedBox(height: 6),
                        Row(children: [
                          if (qty > 0)
                            Chip(
                              label: Text('কার্টে $qty'),
                              backgroundColor: AppColors.lime,
                              side: BorderSide.none,
                            )
                          else
                            const Icon(Icons.add_circle_rounded,
                                color: AppColors.emerald),
                        ]),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFE7DFC8))),
          ),
          child: Row(children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('মোট', style: TextStyle(color: AppColors.muted)),
                Text(taka(_total),
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: FilledButton.icon(
                onPressed: _total == 0
                    ? null
                    : () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('ইনভয়েস তৈরি হয়েছে (নমুনা)')),
                        ),
                icon: const Icon(Icons.receipt_long_rounded),
                label: const Text('বিক্রি সম্পন্ন করুন'),
              ),
            ),
          ]),
        ),
      ],
    );
  }
}
