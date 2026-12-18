import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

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
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(title: 'পণ্য ও স্টক'),
        const SizedBox(height: 20),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(hintText: 'পণ্য খুঁজুন…'),
        ),
        const SizedBox(height: 16),
        for (final p in products) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(
                          p.isLowStock
                              ? 'স্টক কম: মাত্র ${bn(p.stock)} ${p.unit} বাকি'
                              : 'স্টক: ${bn(p.stock)} ${p.unit}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: p.isLowStock
                                ? FontWeight.w700
                                : FontWeight.normal,
                            color: p.isLowStock
                                ? AppColors.danger
                                : AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(taka(p.price),
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.emerald)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
