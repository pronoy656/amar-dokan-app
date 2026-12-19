import 'package:flutter/material.dart';
import 'smooth_nav_bar.dart';

/// Customer bottom navigation: হোম · দোকানসমূহ · লেনদেন · প্রোফাইল.
/// Notifications live on the top bell only, not in the nav bar.
/// Uses the same smooth sliding-pill bar as the owner side.
class CustomerNavBar extends StatelessWidget {
  const CustomerNavBar({super.key, required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  static const items = <SmoothNavItem>[
    SmoothNavItem(Icons.home_outlined, Icons.home_rounded, 'হোম'),
    SmoothNavItem(Icons.storefront_outlined, Icons.storefront_rounded, 'দোকানসমূহ'),
    SmoothNavItem(Icons.swap_horiz_outlined, Icons.swap_horiz_rounded, 'লেনদেন'),
    SmoothNavItem(Icons.person_outline_rounded, Icons.person_rounded, 'প্রোফাইল'),
  ];

  @override
  Widget build(BuildContext context) =>
      SmoothNavBar(items: items, index: index, onTap: onTap);
}
