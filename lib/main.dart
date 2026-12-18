import 'dart:ui';
import 'package:flutter/material.dart';
import 'models/roles.dart';
import 'screens/admin_screens.dart';
import 'screens/choose_role_screen.dart';
import 'screens/customer_flow.dart';
import 'screens/dashboard_screen.dart';
import 'screens/more_screen.dart';
import 'screens/dues_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/pos_screen.dart';
import 'screens/products_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const AmarDokanApp());

class AmarDokanApp extends StatelessWidget {
  const AmarDokanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'আমার দোকান',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const _Root(),
    );
  }
}

enum _Stage { onboarding, chooseRole, login, customer, app }

class _Root extends StatefulWidget {
  const _Root();

  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  _Stage _stage = _Stage.onboarding;
  int _index = 0;
  AppRole _role = AppRole.owner;

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case _Stage.onboarding:
        return OnboardingScreen(
            onDone: () => setState(() => _stage = _Stage.chooseRole));
      case _Stage.chooseRole:
        return ChooseRoleScreen(
          onOwner: () => setState(() => _stage = _Stage.login),
          onUser: () => setState(() => _stage = _Stage.customer),
        );
      case _Stage.login:
        return LoginScreen(
          onLogin: () => setState(() => _stage = _Stage.app),
          onBack: () => setState(() => _stage = _Stage.chooseRole),
        );
      case _Stage.customer:
        return CustomerFlow(
            onExit: () => setState(() => _stage = _Stage.chooseRole));
      case _Stage.app:
        return Scaffold(
          body: GlassBackground(
            purpleTop: true,
            child: SafeArea(
            bottom: false,
            child: IndexedStack(
              index: _index,
              children: _role.isAdmin
                  ? [
                      const AdminHome(),
                      const AdminShops(),
                      const AdminPayments(),
                      MoreScreen(
                        role: _role,
                        onRoleChange: _switchRole,
                        onLogout: _logout,
                      ),
                    ]
                  : [
                      const DashboardScreen(),
                      const ProductsScreen(),
                      const PosScreen(),
                      const DuesScreen(),
                      MoreScreen(
                        role: _role,
                        onRoleChange: _switchRole,
                        onLogout: _logout,
                      ),
                    ],
            ),
            ),
          ),
          bottomNavigationBar: _FloatingNavBar(
            items: _role.isAdmin ? _adminNavItems : _navItems,
            index: _index,
            onTap: (i) => setState(() => _index = i),
          ),
        );
    }
  }

  void _logout() => setState(() {
        _stage = _Stage.chooseRole;
        _index = 0;
      });

  /// Demo preview only: real role comes from login / OTP.
  void _switchRole(AppRole role) => setState(() {
        _role = role;
        _index = 0;
        if (role == AppRole.customer) _stage = _Stage.customer;
      });
}

class _NavItem {
  const _NavItem(this.icon, this.activeIcon, this.label);
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

const _adminNavItems = <_NavItem>[
  _NavItem(Icons.dashboard_outlined, Icons.dashboard_rounded, 'সারসংক্ষেপ'),
  _NavItem(Icons.storefront_outlined, Icons.storefront_rounded, 'দোকান'),
  _NavItem(Icons.payments_outlined, Icons.payments_rounded, 'পরিশোধ'),
  _NavItem(Icons.menu_rounded, Icons.menu_rounded, 'আরও'),
];

const _navItems = <_NavItem>[
  _NavItem(Icons.home_outlined, Icons.home_rounded, 'হোম'),
  _NavItem(Icons.grid_view_outlined, Icons.grid_view_rounded, 'পণ্য'),
  _NavItem(Icons.point_of_sale_outlined, Icons.point_of_sale_rounded, 'বিক্রি'),
  _NavItem(Icons.menu_book_outlined, Icons.menu_book_rounded, 'বাকি'),
  _NavItem(Icons.menu_rounded, Icons.menu_rounded, 'আরও'),
];

/// Variant B glass navbar in website colours: frosted pill, active tab
/// in an emerald oval with white icon, label under every tab.
class _FloatingNavBar extends StatelessWidget {
  const _FloatingNavBar({required this.items, required this.index, required this.onTap});
  final List<_NavItem> items;
  final int index;
  final ValueChanged<int> onTap;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
          height: 74,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.52),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withValues(alpha: 0.9), width: 1.2),
            boxShadow: [
              BoxShadow(color: AppColors.emeraldDark.withValues(alpha: 0.14), blurRadius: 28, offset: const Offset(0, 12)),
            ],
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
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: () => onTap(i),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          width: 52,
          height: 34,
          decoration: BoxDecoration(
            gradient: active
                ? const LinearGradient(colors: [Color(0xFF0E7A5F), AppColors.emerald])
                : null,
            color: active ? null : Colors.white.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(999),
            boxShadow: active
                ? [BoxShadow(color: AppColors.emerald.withValues(alpha: 0.35), blurRadius: 14, offset: const Offset(0, 6))]
                : null,
          ),
          child: Icon(active ? items[i].activeIcon : items[i].icon,
              size: 21, color: active ? Colors.white : AppColors.muted),
        ),
        const SizedBox(height: 3),
        Text(items[i].label,
            style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: active ? AppColors.emeraldDark : AppColors.muted)),
      ]),
    );
  }
}
