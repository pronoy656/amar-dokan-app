import 'package:flutter/material.dart';
import 'models/roles.dart';
import 'features/admin/admin_screens.dart';
import 'features/entry/choose_role_screen.dart';
import 'features/customer/customer_flow.dart';
import 'features/owner/dashboard_screen.dart';
import 'features/owner/more_screen.dart';
import 'features/owner/dues_screen.dart';
import 'features/entry/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'features/entry/welcome_screen.dart';
import 'widgets/navigation/smooth_nav_bar.dart';
import 'features/owner/pos_screen.dart';
import 'features/owner/products_screen.dart';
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

enum _Stage { welcome, onboarding, chooseRole, login, customer, app }

class _Root extends StatefulWidget {
  const _Root();

  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  _Stage _stage = _Stage.welcome;
  int _index = 0;
  AppRole _role = AppRole.owner;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween(begin: const Offset(0.03, 0), end: Offset.zero).animate(anim),
          child: child,
        ),
      ),
      child: KeyedSubtree(key: ValueKey(_stage), child: _stageWidget()),
    );
  }

  Widget _stageWidget() {
    switch (_stage) {
      case _Stage.welcome:
        return WelcomeScreen(
            onDone: () => setState(() => _stage = _Stage.onboarding));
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
          extendBody: true,
          body: GlassBackground(
            purpleTop: true,
            child: SafeArea(
            bottom: false,
            child: SmoothTabStack(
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
          bottomNavigationBar: SmoothNavBar(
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

const _adminNavItems = <SmoothNavItem>[
  SmoothNavItem(Icons.dashboard_outlined, Icons.dashboard_rounded, 'সারসংক্ষেপ'),
  SmoothNavItem(Icons.store_mall_directory_outlined, Icons.store_mall_directory_rounded, 'দোকান'),
  SmoothNavItem(Icons.payments_outlined, Icons.payments_rounded, 'পরিশোধ'),
  SmoothNavItem(Icons.menu_rounded, Icons.menu_rounded, 'আরও'),
];

const _navItems = <SmoothNavItem>[
  SmoothNavItem(Icons.home_outlined, Icons.home_outlined, 'হোম'),
  SmoothNavItem(Icons.grid_view_outlined, Icons.grid_view_rounded, 'পণ্য'),
  SmoothNavItem(Icons.point_of_sale_outlined, Icons.point_of_sale_rounded, 'বিক্রি'),
  SmoothNavItem(Icons.menu_book_outlined, Icons.menu_book_rounded, 'বাকি'),
  SmoothNavItem(Icons.menu_rounded, Icons.menu_rounded, 'আরও'),
];

