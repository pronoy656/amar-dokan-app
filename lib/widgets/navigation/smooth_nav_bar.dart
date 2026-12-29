import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_theme.dart';

class SmoothNavItem {
  const SmoothNavItem(this.icon, this.activeIcon, this.label);
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// Owner / staff / admin: slim pill, icon + label side by side.
/// Customer: purple circle icon, label below.
enum SmoothNavStyle { slimPill, circle }

/// Floating white nav bar. The active tab animates between shapes;
/// inactive tabs stay quiet, monochrome and muted.
class SmoothNavBar extends StatefulWidget {
  const SmoothNavBar({
    super.key,
    required this.items,
    required this.index,
    required this.onTap,
    this.style = SmoothNavStyle.slimPill,
  });
  final List<SmoothNavItem> items;
  final int index; // -1 = none active
  final ValueChanged<int> onTap;
  final SmoothNavStyle style;

  @override
  State<SmoothNavBar> createState() => _SmoothNavBarState();
}

class _SmoothNavBarState extends State<SmoothNavBar> {
  int? _pressed;
  List<SmoothNavItem> get items => widget.items;
  int get index => widget.index;
  bool get _circle => widget.style == SmoothNavStyle.circle;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
        child: Container(
          height: _circle ? 78 : 64,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(_circle ? 28 : 32),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.95),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.purpleDark.withValues(alpha: 0.16),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: _circle ? _circleRow() : _slimPillRow(),
        ),
      ),
    );
  }

  // Variant A: active tab expands into a slim purple pill holding
  // icon + label side by side; the rest show icon only.
  Widget _slimPillRow() {
    return LayoutBuilder(
      builder: (context, c) {
        final n = items.length;
        final activeW = index >= 0
            ? (c.maxWidth * 0.36).clamp(104.0, 142.0)
            : c.maxWidth / n;
        final inactiveW =
            index >= 0 ? (c.maxWidth - activeW) / (n - 1) : c.maxWidth / n;
        return Row(
          children: [
            for (var i = 0; i < n; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 340),
                curve: const Cubic(0.22, 1.1, 0.36, 1),
                width: i == index ? activeW : inactiveW,
                child: _slimTab(i),
              ),
          ],
        );
      },
    );
  }

  Widget _slimTab(int i) {
    final active = i == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = i),
      onTapCancel: () => setState(() => _pressed = null),
      onTap: () => _tap(i),
      child: AnimatedScale(
        scale: _pressed == i ? 0.94 : 1,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          height: 48,
          decoration: BoxDecoration(
            gradient: active
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.purpleLight,
                      AppColors.purple,
                      AppColors.purpleDark,
                    ],
                  )
                : null,
            borderRadius: BorderRadius.circular(999),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: AppColors.purple.withValues(alpha: 0.38),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                active ? items[i].activeIcon : items[i].icon,
                size: 21,
                color: active ? Colors.white : AppColors.muted,
              ),
              if (active) ...[
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    items[i].label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Variant C: active icon sits in a purple circle, label below it.
  Widget _circleRow() {
    return Row(
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(child: _circleTab(i)),
      ],
    );
  }

  Widget _circleTab(int i) {
    final active = i == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = i),
      onTapCancel: () => setState(() => _pressed = null),
      onTap: () => _tap(i),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedScale(
            scale: _pressed == i ? 0.9 : 1,
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOut,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: active
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.purpleLight,
                          AppColors.purple,
                          AppColors.purpleDark,
                        ],
                      )
                    : null,
                boxShadow: active
                    ? [
                        BoxShadow(
                          color: AppColors.purple.withValues(alpha: 0.38),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                active ? items[i].activeIcon : items[i].icon,
                size: 21,
                color: active ? Colors.white : AppColors.muted,
              ),
            ),
          ),
          const SizedBox(height: 3),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              color: active ? AppColors.purple : AppColors.muted,
            ),
            child: Text(items[i].label, maxLines: 1),
          ),
        ],
      ),
    );
  }

  void _tap(int i) {
    setState(() => _pressed = null);
    if (i != index) HapticFeedback.selectionClick();
    widget.onTap(i);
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
