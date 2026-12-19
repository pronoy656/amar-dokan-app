import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SmoothNavItem {
  const SmoothNavItem(this.icon, this.activeIcon, this.label);
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Frosted floating nav with a single sliding emerald pill.
/// The pill glides between tabs (AnimatedPositioned) and icons
/// scale gently, so switching feels smooth instead of jumping.
class SmoothNavBar extends StatelessWidget {
  const SmoothNavBar({super.key, required this.items, required this.index, required this.onTap});
  final List<SmoothNavItem> items;
  final int index; // -1 = none active
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.66),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: Colors.white.withValues(alpha: 0.95), width: 1.2),
                boxShadow: [
                  BoxShadow(color: AppColors.emeraldDark.withValues(alpha: 0.16), blurRadius: 30, offset: const Offset(0, 12)),
                ],
              ),
              child: LayoutBuilder(builder: (context, c) {
                final tabW = c.maxWidth / items.length;
                return Stack(children: [
                  if (index >= 0)
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 380),
                      curve: Curves.easeOutCubic,
                      left: tabW * index + (tabW - 48) / 2,
                      top: 3,
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Color(0xFF0E7A5F), AppColors.emerald]),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(color: AppColors.emerald.withValues(alpha: 0.38), blurRadius: 16, offset: const Offset(0, 6)),
                          ],
                        ),
                      ),
                    ),
                  Row(children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(child: _tab(i)),
                  ]),
                ]);
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(int i) {
    final active = i == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap(i),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        SizedBox(
          height: 40,
          child: AnimatedScale(
            scale: active ? 1.12 : 1.0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Icon(active ? items[i].activeIcon : items[i].icon,
                  key: ValueKey(active),
                  size: 21,
                  color: active ? Colors.white : AppColors.muted),
            ),
          ),
        ),
        const SizedBox(height: 3),
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: TextStyle(
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              color: active ? AppColors.emeraldDark : AppColors.muted),
          child: Text(items[i].label),
        ),
      ]),
    );
  }
}

/// Keeps every tab alive (cart, scroll) but cross-fades + slides
/// between them so page changes feel smooth, never a hard cut.
class SmoothTabStack extends StatelessWidget {
  const SmoothTabStack({super.key, required this.index, required this.children});
  final int index;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      for (var i = 0; i < children.length; i++)
        Positioned.fill(
          child: IgnorePointer(
            ignoring: i != index,
            child: AnimatedOpacity(
              opacity: i == index ? 1 : 0,
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOut,
              child: AnimatedSlide(
                offset: i == index ? Offset.zero : const Offset(0.04, 0),
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                child: children[i],
              ),
            ),
          ),
        ),
    ]);
  }
}
