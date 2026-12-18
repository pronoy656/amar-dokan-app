import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        const TextField(
          decoration: InputDecoration(
            hintText: 'পণ্য খুঁজুন…',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 16),
        for (final p in mockProducts)
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: p.isLowStock ? const Color(0xFFFEE2E2) : AppColors.lime,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.inventory_2_outlined,
                    color: p.isLowStock ? AppColors.danger : AppColors.emerald),
              ),
              title: Text(p.name,
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text(
                p.isLowStock
                    ? 'স্টক কম: মাত্র ${p.stock} ${p.unit} বাকি'
                    : 'স্টক: ${p.stock} ${p.unit}',
                style: TextStyle(
                    color: p.isLowStock ? AppColors.danger : AppColors.muted),
              ),
              trailing: Text(taka(p.price),
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w800)),
            ),
          ),
      ],
    );
  }
}
