import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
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

enum _Stage { onboarding, login, app }

class _Root extends StatefulWidget {
  const _Root();

  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  _Stage _stage = _Stage.onboarding;
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case _Stage.onboarding:
        return OnboardingScreen(
            onDone: () => setState(() => _stage = _Stage.login));
      case _Stage.login:
        return LoginScreen(
            onLogin: () => setState(() => _stage = _Stage.app));
      case _Stage.app:
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: IndexedStack(
              index: _index,
              children: [
                const DashboardScreen(),
                const ProductsScreen(),
                const PosScreen(),
                const DuesScreen(),
                _MoreScreen(
                  onLogout: () => setState(() {
                    _stage = _Stage.login;
                    _index = 0;
                  }),
                ),
              ],
            ),
          ),
          bottomNavigationBar: _FloatingNavBar(
            index: _index,
            onTap: (i) => setState(() => _index = i),
          ),
        );
    }
  }
}

class _MoreScreen extends StatelessWidget {
  const _MoreScreen({required this.onLogout});
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        const ScreenHeader(title: 'আরও', subtitle: 'রহিম স্টোর'),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              const ListTile(
                leading: Icon(Icons.receipt_long_outlined),
                title: Text('ইনভয়েস'),
              ),
              const Divider(height: 1, indent: 56),
              const ListTile(
                leading: Icon(Icons.bar_chart_outlined),
                title: Text('রিপোর্ট'),
              ),
              const Divider(height: 1, indent: 56),
              const ListTile(
                leading: Icon(Icons.people_outline_rounded),
                title: Text('কর্মচারী'),
              ),
              const Divider(height: 1, indent: 56),
              ListTile(
                leading: const Icon(Icons.logout_rounded,
                    color: AppColors.danger),
                title: const Text('লগআউট',
                    style: TextStyle(color: AppColors.danger)),
                onTap: onLogout,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.activeIcon, this.label);
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

const _navItems = <_NavItem>[
  _NavItem(Icons.home_outlined, Icons.home_rounded, 'হোম'),
  _NavItem(Icons.grid_view_outlined, Icons.grid_view_rounded, 'পণ্য'),
  _NavItem(Icons.point_of_sale_outlined, Icons.point_of_sale_rounded, 'বিক্রি'),
  _NavItem(Icons.menu_book_outlined, Icons.menu_book_rounded, 'বাকি'),
  _NavItem(Icons.menu_rounded, Icons.menu_rounded, 'আরও'),
];

/// Floating rounded-pill bottom navigation with a soft shadow and an
/// animated emerald indicator behind the active tab.
class _FloatingNavBar extends StatelessWidget {
  const _FloatingNavBar({required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(36),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.emeraldDark.withValues(alpha: 0.14),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              for (var i = 0; i < _navItems.length; i++)
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(36),
                    onTap: () => onTap(i),
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: i == index
                              ? AppColors.emerald
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              i == index
                                  ? _navItems[i].activeIcon
                                  : _navItems[i].icon,
                              size: 23,
                              color: i == index
                                  ? Colors.white
                                  : AppColors.muted,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _navItems[i].label,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: i == index
                                    ? Colors.white
                                    : AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
