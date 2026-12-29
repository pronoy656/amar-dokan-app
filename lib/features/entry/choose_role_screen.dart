import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/brand/app_logo.dart';

/// After splash: who is opening the app? Two big clear cards, no confusion.
/// Owner (দোকানদার) -> email + password login -> dashboard.
/// User (ক্রেতা) -> email -> OTP -> own dues screen.
/// Cards use the owner-home tinted glass (lavender hero, lime stat).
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
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
            children: [
              const Center(child: AppLogo(size: 88)),
              const SizedBox(height: 24),
              const Text('আমার দোকান',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.emeraldDark)),
              const SizedBox(height: 8),
              const Text('আপনি কে? বেছে নিন',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17, color: AppColors.muted)),
              const SizedBox(height: 40),
              _RoleCard(
                icon: Icons.storefront_rounded,
                tint: AppColors.lavender,
                title: 'দোকানদার',
                subtitle: 'দোকানের হিসাব, বিক্রি ও বাকি সামলান',
                hint: 'ইমেইল ও পাসওয়ার্ড দিয়ে লগইন',
                onTap: onOwner,
              ),
              const SizedBox(height: 14),
              _RoleCard(
                icon: Icons.menu_book_rounded,
                tint: AppColors.lime,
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
    required this.tint,
    required this.title,
    required this.subtitle,
    required this.hint,
    required this.onTap,
  });
  final IconData icon;
  final Color tint;
  final String title;
  final String subtitle;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      tint: tint,
      padding: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.limeBarStrong,
                    AppColors.emerald,
                    AppColors.emeraldDark,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.emerald.withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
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
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.emeraldDark)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(
                            fontSize: 14.5,
                            color: AppColors.muted,
                            height: 1.4)),
                    const SizedBox(height: 6),
                    Text(hint,
                        style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.emerald)),
                  ]),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 18, color: AppColors.emeraldDark),
          ]),
        ),
      ),
    );
  }
}
