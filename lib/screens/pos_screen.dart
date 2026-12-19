import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class PosScreen extends StatefulWidget {
  const PosScreen({super.key});

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  // Starts like the design mockup: চাল × ২, সয়াবিন তেল × ১.
  final Map<String, int> _cart = {'1': 2, '2': 1};

  double get _total => mockProducts.fold(
        0,
        (sum, p) => sum + p.price * (_cart[p.id] ?? 0),
      );

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(
            title: 'বিক্রি', subtitle: 'পণ্যে ছোঁয়া দিলেই কার্টে যোগ হবে'),
        const SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.28,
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
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.name,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800)),
                      const Spacer(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Text('${taka(p.price)} / ${p.unit}',
                                style:
                                    const TextStyle(color: AppColors.muted)),
                          ),
                          if (qty > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.emerald,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text('কার্টে ${bn(qty)}',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700)),
                            )
                          else
                            Container(
                              width: 34,
                              height: 34,
                              decoration: const BoxDecoration(
                                color: AppColors.lime,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.add_rounded,
                                  size: 20, color: AppColors.emeraldDark),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('কার্ট',
                    style:
                        TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                if (_cart.isEmpty)
                  const Text('কার্ট খালি', style: TextStyle(color: AppColors.muted))
                else
                  for (final p in mockProducts.where((p) => (_cart[p.id] ?? 0) > 0))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                              child: Text('${p.name} × ${bn(_cart[p.id]!)}')),
                          Text(taka(p.price * _cart[p.id]!),
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                const Divider(height: 24),
                Row(
                  children: [
                    const Expanded(
                        child: Text('মোট',
                            style: TextStyle(fontWeight: FontWeight.w800))),
                    Text(taka(_total),
                        style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppColors.emerald)),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _total == 0
              ? null
              : () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ইনভয়েস তৈরি হয়েছে (নমুনা)')),
                  ),
          child: const Text('বিক্রি সম্পন্ন করুন'),
        ),
      ],
    );
  }
}
