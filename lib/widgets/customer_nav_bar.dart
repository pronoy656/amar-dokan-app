import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Customer bottom navigation: হোম · দোকানসমূহ · লেনদেন · প্রোফাইল.
/// Notifications live on the top bell only, not in the nav bar.
class CustomerNavBar extends StatelessWidget {
  const CustomerNavBar({super.key, required this.index, required this.onTap});
  final int index; // -1 = no tab active (pushed screens)
  final ValueChanged<int> onTap;

  static const items = <(IconData, IconData, String)>[
    (Icons.home_outlined, Icons.home_rounded, 'হোম'),
    (Icons.storefront_outlined, Icons.storefront_rounded, 'দোকানসমূহ'),
    (Icons.swap_horiz_outlined, Icons.swap_horiz_rounded, 'লেনদেন'),
    (Icons.person_outline_rounded, Icons.person_rounded, 'প্রোফাইল'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 66,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white.withValues(alpha: 0.9), width: 1.2),
                boxShadow: [BoxShadow(color: AppColors.emeraldDark.withValues(alpha: 0.12), blurRadius: 24, offset: const Offset(0, 10))],
              ),
              child: Row(children: [
                for (var i = 0; i < items.length; i++) Expanded(child: _tab(i)),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(int i) {
    final active = i == index;
    final (icon, activeIcon, label) = items[i];
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: () => onTap(i),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          width: 44,
          height: 30,
          decoration: BoxDecoration(
            color: active ? AppColors.emerald : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Icon(active ? activeIcon : icon, size: 19,
              color: active ? Colors.white : AppColors.muted),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
            color: active ? AppColors.emeraldDark : AppColors.muted)),
      ]),
    );
  }
}
