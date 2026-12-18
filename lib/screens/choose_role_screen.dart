import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

/// After splash: who is opening the app? Two big clear cards, no confusion.
/// Owner (দোকানদার) -> email + password login -> dashboard.
/// User (ক্রেতা) -> email -> OTP -> own dues screen.
class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen(
      {super.key, required this.onOwner, required this.onUser});
  final VoidCallback onOwner;
  final VoidCallback onUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
            children: [
              const Center(child: AppLogo(size: 88)),
              const SizedBox(height: 24),
              const Text('আমার দোকান',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('আপনি কে? বেছে নিন',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17, color: AppColors.muted)),
              const SizedBox(height: 40),
              _RoleCard(
                icon: Icons.storefront_rounded,
                title: 'দোকানদার',
                subtitle: 'দোকানের হিসাব, বিক্রি ও বাকি সামলান',
                hint: 'ইমেইল ও পাসওয়ার্ড দিয়ে লগইন',
                onTap: onOwner,
              ),
              const SizedBox(height: 18),
              _RoleCard(
                icon: Icons.menu_book_rounded,
                title: 'ক্রেতা',
                subtitle: 'আমার বাকি কত, কোন দোকানে — দেখুন',
                hint: 'ইমেইলে আসা কোড (OTP) দিয়ে ঢুকুন',
                onTap: onUser,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.hint,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF0E7A5F), AppColors.emerald]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, size: 32, color: Colors.white),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(
                            fontSize: 14.5,
                            color: AppColors.muted,
                            height: 1.4)),
                    const SizedBox(height: 6),
                    Text(hint,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.emerald)),
                  ]),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 18, color: AppColors.muted),
          ]),
        ),
      ),
    );
  }
}
