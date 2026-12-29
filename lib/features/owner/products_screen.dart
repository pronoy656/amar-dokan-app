import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';
import '../../theme/app_theme.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final products = mockProducts
        .where((p) => p.name.contains(_query.trim()))
        .toList();
    final lowStock = mockProducts.where((p) => p.isLowStock).length;
    const tints = [
      AppColors.yellowSoft,
      AppColors.lime,
      AppColors.lavender,
      AppColors.pinkSoft,
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        ScreenHeader(
          title: 'পণ্য ও স্টক',
          subtitle:
              '${bn(mockProducts.length)}টি পণ্য · ${bn(lowStock)}টির স্টক কম',
        ),
        const SizedBox(height: 20),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            hintText: 'পণ্য খুঁজুন…',
            prefixIcon: Icon(Icons.search_rounded, color: AppColors.muted),
          ),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'সব পণ্য'),
        const SizedBox(height: 12),
        if (products.isEmpty)
          const GlassCard(
            radius: 20,
            child: Text('কোনো পণ্য পাওয়া যায়নি',
                style: TextStyle(color: AppColors.muted)),
          ),
        for (var i = 0; i < products.length; i++) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: tints[i % tints.length],
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(Icons.inventory_2_outlined,
                      color: AppColors.emeraldDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(products[i].name,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 3),
                      Text(
                        products[i].isLowStock
                            ? 'স্টক কম: মাত্র ${bn(products[i].stock)} ${products[i].unit} বাকি'
                            : 'স্টক: ${bn(products[i].stock)} ${products[i].unit}',
                        style: numStyle(
                          size: 13,
                          weight: products[i].isLowStock
                              ? FontWeight.w800
                              : FontWeight.w700,
                          color: products[i].isLowStock
                              ? AppColors.danger
                              : AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(taka(products[i].price),
                        style: numStyle(size: 17, color: AppColors.emerald)),
                    Text('প্রতি ${products[i].unit}',
                        style: const TextStyle(
                            fontSize: 11.5, color: AppColors.muted)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
