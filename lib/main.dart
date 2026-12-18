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
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              destinations: const [
                NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: 'হোম'),
                NavigationDestination(
                    icon: Icon(Icons.grid_view_outlined),
                    selectedIcon: Icon(Icons.grid_view_rounded),
                    label: 'পণ্য'),
                NavigationDestination(
                    icon: Icon(Icons.radio_button_unchecked_rounded),
                    selectedIcon: Icon(Icons.radio_button_checked_rounded),
                    label: 'বিক্রি'),
                NavigationDestination(
                    icon: Icon(Icons.menu_book_outlined),
                    selectedIcon: Icon(Icons.menu_book_rounded),
                    label: 'বাকি'),
                NavigationDestination(
                    icon: Icon(Icons.menu_rounded),
                    selectedIcon: Icon(Icons.menu_rounded),
                    label: 'আরও'),
              ],
            ),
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
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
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
