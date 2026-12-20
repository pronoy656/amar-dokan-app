import 'package:flutter/material.dart';
import 'smooth_nav_bar.dart';

/// Customer bottom navigation: হোম · দোকানসমূহ · লেনদেন · প্রোফাইল.
/// Notifications live on the top bell only, not in the nav bar.
/// Variant C: active icon in a purple circle, label below.
/// (Owner / staff / admin use the slim-pill variant instead.)
class CustomerNavBar extends StatelessWidget {
  const CustomerNavBar({super.key, required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  static const items = <SmoothNavItem>[
    SmoothNavItem(Icons.home_outlined, Icons.home_outlined, 'হোম'),
    SmoothNavItem(Icons.store_mall_directory_outlined, Icons.store_mall_directory_rounded, 'দোকানসমূহ'),
    SmoothNavItem(Icons.swap_horiz_outlined, Icons.swap_horiz_rounded, 'লেনদেন'),
    SmoothNavItem(Icons.account_circle_outlined, Icons.account_circle_rounded, 'প্রোফাইল'),
  ];

  @override
  Widget build(BuildContext context) =>
      SmoothNavBar(
        items: items,
        index: index,
        onTap: onTap,
        style: SmoothNavStyle.circle,
      );
}
