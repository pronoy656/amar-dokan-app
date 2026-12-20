import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

class SmoothNavItem {
  const SmoothNavItem(this.icon, this.activeIcon, this.label);
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Frosted floating nav with a soft expanding deep purple pill.
/// The wide pill (icon + label inside) glides between tabs
/// (AnimatedPositioned); inactive tabs stay quiet and muted.
class SmoothNavBar extends StatefulWidget {
  const SmoothNavBar({
    super.key,
    required this.items,
    required this.index,
    required this.onTap,
  });
  final List<SmoothNavItem> items;
  final int index; // -1 = none active
  final ValueChanged<int> onTap;

  @override
  State<SmoothNavBar> createState() => _SmoothNavBarState();
}

class _SmoothNavBarState extends State<SmoothNavBar> {
  int? _pressed;
  List<SmoothNavItem> get items => widget.items;
  int get index => widget.index;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
        child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.95),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.emeraldDark.withValues(alpha: 0.16),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: LayoutBuilder(
                builder: (context, c) {
                  final tabW = c.maxWidth / items.length;
                  return Stack(
                    children: [
                      if (index >= 0)
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 320),
                          curve: const Cubic(0.22, 1.18, 0.36, 1), // gentle spring overshoot
                          left: tabW * index + 4,
                          top: 10,
                          child: AnimatedScale(
                            scale: _pressed == index ? 0.94 : 1,
                            duration: const Duration(milliseconds: 140),
                            curve: Curves.easeOut,
                            child: Container(
                            // Flattened (chapta) rounded pill: wider and
                            // shorter than before so it never reads as a
                            // square box, but not fully round either.
                            width: tabW - 8,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.purpleLight,
                                  AppColors.purple,
                                  AppColors.purpleDark,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: AppColors.purpleDark.withValues(
                                  alpha: 0.55,
                                ),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.purple.withValues(
                                    alpha: 0.38,
                                  ),
                                  blurRadius: 14,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            ),
                          ),
                        ),
                      Row(
                        children: [
                          for (var i = 0; i < items.length; i++)
                            Expanded(child: _tab(i)),
                        ],
                      ),
                    ],
                  );
                },
              ),
        ),
      ),
    );
  }

  Widget _tab(int i) {
    final active = i == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = i),
      onTapCancel: () => setState(() => _pressed = null),
      onTap: () {
        setState(() => _pressed = null);
        if (!active) HapticFeedback.selectionClick();
        widget.onTap(i);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 32,
            child: AnimatedSlide(
              offset: active ? const Offset(0, -0.06) : Offset.zero,
              duration: const Duration(milliseconds: 360),
              curve: Curves.easeOutCubic,
              child: AnimatedScale(
              scale: active ? 1.14 : 1.0,
              duration: const Duration(milliseconds: 380),
              curve: Curves.easeOutBack,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: Icon(
                  active ? items[i].activeIcon : items[i].icon,
                  key: ValueKey(active),
                  size: 21,
                  color: active ? Colors.white : AppColors.muted,
                ),
              ),
              ),
            ),
          ),
          const SizedBox(height: 3),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              color: active ? Colors.white : AppColors.muted,
            ),
            child: Text(items[i].label),
          ),
        ],
      ),
    );
  }
}

/// Keeps every tab alive (cart, scroll) and moves between them with a
/// direction-aware crossfade + slide + subtle scale. Only transform and
/// opacity animate (GPU-cheap), each page sits in its own RepaintBoundary,
/// so transitions hold 60fps with no jank or hard cuts.
class SmoothTabStack extends StatefulWidget {
  const SmoothTabStack({
    super.key,
    required this.index,
    required this.children,
  });
  final int index;
  final List<Widget> children;

  @override
  State<SmoothTabStack> createState() => _SmoothTabStackState();
}

class _SmoothTabStackState extends State<SmoothTabStack> {
  int _prev = 0;

  @override
  void didUpdateWidget(SmoothTabStack old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) _prev = old.index;
  }

  @override
  Widget build(BuildContext context) {
    final dir = widget.index >= _prev ? 1.0 : -1.0;
    // Only the active page is painted; the rest stay alive offstage
    // (cart/scroll kept) so a tab change never paints five blurred
    // pages at once. The incoming page fades/slides in once.
    return Stack(
      children: [
        for (var i = 0; i < widget.children.length; i++)
          Positioned.fill(
            child: Offstage(
              offstage: i != widget.index,
              child: TickerMode(
                enabled: i == widget.index,
                child: i == widget.index
                    ? TweenAnimationBuilder<double>(
                        key: ValueKey(widget.index),
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        builder: (context, v, child) => Opacity(
                          opacity: v,
                          child: Transform.translate(
                            offset: Offset(18 * dir * (1 - v), 0),
                            child: child,
                          ),
                        ),
                        child: RepaintBoundary(child: widget.children[i]),
                      )
                    : RepaintBoundary(child: widget.children[i]),
              ),
            ),
          ),
      ],
    );
  }
}
