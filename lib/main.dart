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

/// Premium dark-emerald floating bar: raised yellow POS action in the
/// centre (selling is the app's main job), lime active state with a dot,
/// muted white inactive tabs. Labels stay visible on every tab.
class _FloatingNavBar extends StatelessWidget {
  const _FloatingNavBar({required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 70,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0E7A5F), AppColors.emeraldDark],
                ),
                borderRadius: BorderRadius.circular(35),
                border: Border.all(
                    color: Colors.white.withValues(alpha: 0.14)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.emeraldDark.withValues(alpha: 0.45),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Row(
                children: [
                  for (var i = 0; i < _navItems.length; i++)
                    Expanded(
                      child: i == 2
                          ? const SizedBox.shrink()
                          : _tab(i),
                    ),
                ],
              ),
            ),
            Positioned(
              bottom: 34,
              child: GestureDetector(
                onTap: () => onTap(2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      curve: Curves.easeOutBack,
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.yellow,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: index == 2
                              ? Colors.white
                              : AppColors.cream,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.yellow.withValues(alpha: 0.55),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.point_of_sale_rounded,
                          size: 27, color: Color(0xFF3A2A00)),
                    ),
                    const SizedBox(height: 5),
                    Text('বিক্রি',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: index == 2
                              ? AppColors.yellow
                              : Colors.white.withValues(alpha: 0.75),
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(int i) {
    final active = i == index;
    return InkWell(
      borderRadius: BorderRadius.circular(35),
      onTap: () => onTap(i),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedScale(
            scale: active ? 1.12 : 1,
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutBack,
            child: Icon(
              active ? _navItems[i].activeIcon : _navItems[i].icon,
              size: 24,
              color: active
                  ? const Color(0xFFC6F16D)
                  : Colors.white.withValues(alpha: 0.62),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            _navItems[i].label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: active
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.62),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            width: active ? 16 : 4,
            height: 4,
            decoration: BoxDecoration(
              color: active
                  ? AppColors.yellow
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
