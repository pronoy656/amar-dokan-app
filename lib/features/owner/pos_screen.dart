import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';
import '../../models/shop_models.dart';
import '../../theme/app_theme.dart';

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

  int get _itemCount => _cart.values.fold(0, (sum, qty) => sum + qty);

  void _addToCart(Product p) {
    final qty = _cart[p.id] ?? 0;
    if (qty >= p.stock) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                '${p.name} স্টকে মাত্র ${bn(p.stock)} ${p.unit} আছে')),
      );
      return;
    }
    setState(() => _cart[p.id] = qty + 1);
  }

  @override
  Widget build(BuildContext context) {
    const tints = [
      AppColors.yellowSoft,
      AppColors.lime,
      AppColors.lavender,
      AppColors.pinkSoft,
    ];
    final screenW = MediaQuery.sizeOf(context).width;
    final sidePad = screenW < 360 ? 16.0 : 20.0;
    return ListView(
      padding: EdgeInsets.fromLTRB(sidePad, 24, sidePad, 110),
      children: [
        const ScreenHeader(
            title: 'বিক্রি', subtitle: 'পণ্যে ছোঁয়া দিলেই কার্টে যোগ হবে'),
        const SizedBox(height: 18),
        const SectionTitle(title: 'পণ্য বেছে নিন'),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            // Responsive: column count and card height follow the real
            // available width and the user's text size, so cards never
            // overflow on narrow phones or with larger fonts.
            final textScale =
                MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.35);
            final columns = constraints.maxWidth >= 560
                ? 3
                : constraints.maxWidth < 300
                    ? 1
                    : 2;
            final cardHeight = 136.0 * textScale;
            return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: cardHeight,
          ),
          itemCount: mockProducts.length,
          itemBuilder: (context, i) {
            final p = mockProducts[i];
            final qty = _cart[p.id] ?? 0;
            return GlassCard(
              radius: 20,
              tint: qty > 0 ? AppColors.lavender : null,
              padding: EdgeInsets.zero,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => _addToCart(p),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: tints[i % tints.length],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.inventory_2_outlined,
                            size: 19, color: AppColors.emeraldDark),
                      ),
                      const SizedBox(height: 6),
                      Text(p.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 15.5, fontWeight: FontWeight.w800)),
                      const Spacer(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Text('${taka(p.price)} / ${p.unit}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: numStyle(
                                    size: 13.5,
                                    color: AppColors.muted,
                                    weight: FontWeight.w700)),
                          ),
                          if (qty > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.emerald,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text('কার্টে ${bn(qty)}',
                                  maxLines: 1,
                                  softWrap: false,
                                  style: numStyle(
                                      size: 12.5, color: Colors.white)),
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
            );
          },
        ),
        const SizedBox(height: 18),
        SectionTitle(
          title: 'কার্ট',
          accent: const Color(0xFF0B6350),
          trailing: Text('${bn(_itemCount)}টি পণ্য',
              style: numStyle(
                  size: 13, color: AppColors.muted, weight: FontWeight.w700)),
        ),
        const SizedBox(height: 12),
        GlassCard(
          tint: AppColors.lavender,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_cart.isEmpty)
                const Text('কার্ট খালি', style: TextStyle(color: AppColors.muted))
              else
                for (final p
                    in mockProducts.where((p) => (_cart[p.id] ?? 0) > 0))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text('${p.name} × ${bn(_cart[p.id]!)}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: numStyle(
                                    size: 14.5, weight: FontWeight.w700))),
                        const SizedBox(width: 10),
                        Text(taka(p.price * _cart[p.id]!),
                            maxLines: 1,
                            softWrap: false,
                            style: numStyle(size: 15)),
                      ],
                    ),
                  ),
              const Divider(height: 18, color: Colors.white),
              Row(
                children: [
                  const Expanded(
                      child: Text('মোট',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800))),
                  const SizedBox(width: 10),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(taka(_total),
                          maxLines: 1,
                          softWrap: false,
                          style: numStyle(
                              size: 21, color: AppColors.emeraldDark)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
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
