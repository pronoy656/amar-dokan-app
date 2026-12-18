import 'package:flutter/material.dart';
import '../models/roles.dart';
import '../theme/app_theme.dart';
import 'manage_screens.dart';
import 'owner_screens.dart';

/// আরও tab, role-aware:
/// - Owner: invoices, expenses, reports, staff, billing/Pro, settings
/// - Staff: invoices, expenses only (no owner panel, billing, delete)
/// - Demo role switch at the bottom to preview every role's UI.
class MoreScreen extends StatelessWidget {
  const MoreScreen({
    super.key,
    required this.role,
    required this.onRoleChange,
    required this.onLogout,
  });
  final AppRole role;
  final ValueChanged<AppRole> onRoleChange;
  final VoidCallback onLogout;

  void _open(BuildContext context, Widget screen) => Navigator.push(
      context, MaterialPageRoute<void>(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final isOwner = role.isOwner;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
      children: [
        ScreenHeader(
            title: 'আরও',
            subtitle: role.isAdmin ? 'প্ল্যাটফর্ম অ্যাডমিন' : 'রহিম স্টোর'),
        const SizedBox(height: 20),
        GlassCard(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: AppColors.lime,
              child: Text(role.personName.characters.first,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.emeraldDark)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(role.personName,
                    style: const TextStyle(
                        fontSize: 17.5, fontWeight: FontWeight.w800)),
                Text(role.label,
                    style: const TextStyle(
                        fontSize: 13.5, color: AppColors.muted)),
              ]),
            ),
            if (isOwner)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: AppColors.yellow,
                    borderRadius: BorderRadius.circular(999)),
                child: const Text('Pro',
                    style: TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.w800)),
              ),
          ]),
        ),
        const SizedBox(height: 16),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Column(children: [
            _Item(Icons.receipt_long_outlined, 'ইনভয়েস',
                () => _open(context, const InvoicesScreen())),
            _Item(Icons.wallet_outlined, 'খরচ',
                () => _open(context, const ExpensesScreen())),
            if (isOwner) ...[
              _Item(Icons.bar_chart_outlined, 'রিপোর্ট',
                  () => _open(context, const ReportsScreen())),
              _Item(Icons.people_outline_rounded, 'কর্মচারী',
                  () => _open(context, const StaffScreen())),
              _Item(Icons.workspace_premium_outlined, 'বিলিং ও Pro',
                  () => _open(context, const BillingScreen())),
              _Item(Icons.settings_outlined, 'দোকানের সেটিংস',
                  () => _open(context, const SettingsScreen())),
            ],
            if (role.isStaff)
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 12),
                child: Text(
                    'কর্মচারী হিসেবে আপনি বিক্রি, বাকি আদায় ও খরচ যোগ করতে পারবেন। মালিকের প্যানেল ও বিলিং শুধু মালিকের জন্য।',
                    style: TextStyle(
                        fontSize: 13.5, color: AppColors.muted, height: 1.5)),
              ),
            ListTile(
              leading: const Icon(Icons.logout_rounded,
                  color: AppColors.danger),
              title: const Text('লগআউট',
                  style: TextStyle(color: AppColors.danger)),
              onTap: onLogout,
            ),
          ]),
        ),
        const SizedBox(height: 22),
        const Text('ডেমো: role বদলে UI দেখুন',
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        const Text(
            'আসল app-এ login-এর পর role নিজে থেকেই ঠিক হবে। এখানে শুধু preview-এর জন্য বদলানো যাচ্ছে।',
            style: TextStyle(fontSize: 13, color: AppColors.muted, height: 1.5)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final r in AppRole.values)
            ChoiceChip(
              label: Text(r.label),
              selected: r == role,
              onSelected: (_) => onRoleChange(r),
              selectedColor: AppColors.emerald,
              labelStyle: TextStyle(
                  color: r == role ? Colors.white : AppColors.ink,
                  fontWeight: FontWeight.w700),
              backgroundColor: Colors.white.withValues(alpha: 0.6),
              side: BorderSide.none,
            ),
        ]),
      ],
    );
  }
}

class _Item extends StatelessWidget {
  const _Item(this.icon, this.title, this.onTap);
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ListTile(
        leading: Icon(icon, color: AppColors.emeraldDark),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right_rounded,
            color: AppColors.muted),
        onTap: onTap,
      );
}
