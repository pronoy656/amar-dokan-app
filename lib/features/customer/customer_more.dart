import 'package:flutter/material.dart';
import '../../data/mock/mock_roles_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/illustrations/store_illustration.dart';

/// Owner-homepage header: muted subtitle over a big emerald-dark title.
class _CustomerHeader extends StatelessWidget {
  const _CustomerHeader({required this.title, this.subtitle});
  final String title;
  final String? subtitle;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (subtitle != null)
            Text(subtitle!,
                style: const TextStyle(
                    color: AppColors.muted, fontWeight: FontWeight.w600)),
          Text(title,
              style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  color: AppColors.emeraldDark)),
        ],
      );
}

/// Customer ইতিহাস: every payment with its generated invoice.
class CustomerHistoryScreen extends StatelessWidget {
  const CustomerHistoryScreen({super.key, required this.records});
  final List<PaymentRecord> records;

  @override
  Widget build(BuildContext context) {
    final totalPaid = records.fold<double>(0, (s, r) => s + r.amount);
    return ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 120), children: [
      const _CustomerHeader(
          title: 'লেনদেন', subtitle: 'আপনার সব পরিশোধ ও ইনভয়েস'),
      const SizedBox(height: 18),
      GlassCard(
        tint: AppColors.lime,
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.receipt_long_outlined,
                color: AppColors.emeraldDark),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('মোট পরিশোধ করেছেন',
                  style: TextStyle(
                      color: AppColors.muted, fontWeight: FontWeight.w600)),
              Text(taka(totalPaid),
                  style: numStyle(size: 26, color: AppColors.emeraldDark)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(999)),
            child: Text('${bn(records.length)}টি ইনভয়েস',
                style: numStyle(size: 12, color: AppColors.emeraldDark)),
          ),
        ]),
      ),
      const SizedBox(height: 22),
      const SectionTitle(title: 'সব লেনদেন'),
      const SizedBox(height: 12),
      for (final record in records) ...[
        GlassCard(
          radius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                  color: _methodColor(record.method).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(15)),
              child: Icon(Icons.payments_outlined,
                  color: _methodColor(record.method)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(record.shop,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w800)),
                Text(
                    '${bn(record.invoiceNo)} · ${record.method} · ${record.when}',
                    style:
                        const TextStyle(fontSize: 13, color: AppColors.muted)),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(taka(record.amount),
                  style: numStyle(size: 16.5, color: AppColors.emeraldDark)),
              const SizedBox(height: 3),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(999)),
                child: Text(record.status,
                    style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.emeraldDark)),
              ),
            ]),
          ]),
        ),
        const SizedBox(height: 10),
      ],
    ]);
  }

  Color _methodColor(String method) => switch (method) {
        'বিকাশ' => const Color(0xFFE2136E),
        'নগদ' => const Color(0xFFF6921E),
        'রকেট' => const Color(0xFF8C3494),
        _ => AppColors.emerald,
      };
}

/// Customer নোটিফিকেশন: new dues, payment confirmations, reminders.
class CustomerNotificationsScreen extends StatelessWidget {
  const CustomerNotificationsScreen({super.key, required this.items});
  final List<CustomerNotification> items;

  @override
  Widget build(BuildContext context) {
    final unread = items.where((n) => n.unread).length;
    return ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 120), children: [
      SectionTitle(
        title: 'সাম্প্রতিক নোটিফিকেশন',
        accent: const Color(0xFFF2A65A),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
              color: unread == 0 ? AppColors.lime : AppColors.pinkSoft,
              borderRadius: BorderRadius.circular(999)),
          child: Text(
              unread == 0
                  ? 'সব পড়া হয়েছে'
                  : '${bn(unread)}টি নতুন',
              style: numStyle(
                  size: 12,
                  color: unread == 0
                      ? AppColors.emeraldDark
                      : AppColors.danger)),
        ),
      ),
      const SizedBox(height: 12),
      for (final item in items) ...[
        GlassCard(
          radius: 20,
          tint: item.unread ? AppColors.lavender : null,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                  color: _kindColor(item.kind).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(15)),
              child: Icon(_kindIcon(item.kind), color: _kindColor(item.kind)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: Text(item.title,
                        style: TextStyle(
                            fontSize: 15.5,
                            fontWeight:
                                item.unread ? FontWeight.w800 : FontWeight.w700)),
                  ),
                  if (item.unread)
                    Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                          color: AppColors.danger, shape: BoxShape.circle),
                    ),
                ]),
                const SizedBox(height: 3),
                Text(item.body,
                    style: const TextStyle(
                        fontSize: 13.5, color: AppColors.muted, height: 1.45)),
                const SizedBox(height: 5),
                Text(item.when,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.muted)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 10),
      ],
    ]);
  }

  Color _kindColor(String kind) => switch (kind) {
        'পরিশোধ' => AppColors.emerald,
        'অফার' => const Color(0xFFB7791F),
        _ => AppColors.danger,
      };

  IconData _kindIcon(String kind) => switch (kind) {
        'পরিশোধ' => Icons.check_circle_outline_rounded,
        'অফার' => Icons.local_offer_outlined,
        _ => Icons.menu_book_outlined,
      };
}

/// Customer প্রোফাইল: avatar, details, settings and logout.
class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({
    super.key,
    required this.totalDue,
    required this.shopCount,
    required this.onLogout,
  });
  final double totalDue;
  final int shopCount;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 120), children: [
      const _CustomerHeader(title: 'আমার প্রোফাইল', subtitle: 'আপনার তথ্য ও সেটিংস'),
      const SizedBox(height: 18),
      GlassCard(
        tint: AppColors.lavender,
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          const GlassCard(
            radius: 999,
            padding: EdgeInsets.all(5),
            child: CustomerAvatar(size: 88),
          ),
          const SizedBox(height: 14),
          Text(mockCustomer.name,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.emeraldDark)),
          const SizedBox(height: 3),
          Text(mockCustomer.email,
              style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(
                child: _stat(taka(totalDue), 'মোট বাকি', AppColors.danger,
                    AppColors.pinkSoft)),
            const SizedBox(width: 12),
            Expanded(
                child: _stat('${bn(shopCount)}টি', 'দোকানে বাকি',
                    AppColors.emeraldDark, AppColors.lime)),
          ]),
        ]),
      ),
      const SizedBox(height: 22),
      const SectionTitle(title: 'আমার তথ্য', accent: Color(0xFF8B7BC7)),
      const SizedBox(height: 12),
      GlassCard(
        radius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(children: [
          _tile(Icons.phone_outlined, 'মোবাইল নম্বর', mockCustomer.phone,
              AppColors.yellowSoft),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.location_on_outlined, 'ঠিকানা', mockCustomer.area,
              AppColors.lime),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.notifications_outlined, 'নোটিফিকেশন', 'চালু আছে',
              AppColors.lavender),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.language_outlined, 'ভাষা', 'বাংলা', AppColors.pinkSoft),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.help_outline_rounded, 'সাহায্য', 'প্রশ্ন ও উত্তর',
              AppColors.yellowSoft),
        ]),
      ),
      const SizedBox(height: 20),
      OutlinedButton.icon(
        onPressed: () => _confirmLogout(context),
        icon: const Icon(Icons.logout_rounded, color: AppColors.danger),
        label: const Text('লগ আউট করুন',
            style: TextStyle(
                color: AppColors.danger,
                fontSize: 16.5,
                fontWeight: FontWeight.w800)),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          backgroundColor: Colors.white.withValues(alpha: 0.6),
          side: const BorderSide(color: Color(0xFFF3C2C2), width: 1.4),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    ]);
  }

  Widget _stat(String value, String label, Color color, Color bg) =>
      Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
            color: bg.withValues(alpha: 0.85),
            border: Border.all(
                color: Colors.white.withValues(alpha: 0.85), width: 1.2),
            borderRadius: BorderRadius.circular(18)),
        child: Column(children: [
          Text(value, style: numStyle(size: 20, color: color)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.muted,
                  fontWeight: FontWeight.w600)),
        ]),
      );

  Widget _tile(IconData icon, String title, String value, Color bg) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: bg, borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, size: 20, color: AppColors.emeraldDark),
          ),
          const SizedBox(width: 13),
          Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 15.5, fontWeight: FontWeight.w700))),
          Text(value,
              style: const TextStyle(
                  color: AppColors.muted, fontWeight: FontWeight.w600)),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded,
              size: 20, color: AppColors.muted),
        ]),
      );

  void _confirmLogout(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(999))),
          const SizedBox(height: 22),
          const Text('লগ আউট করবেন?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('আবার ঢুকতে ইমেইলে কোড (OTP) লাগবে।',
              style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              Navigator.of(sheetContext).pop();
              onLogout();
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('হ্যাঁ, লগ আউট করুন'),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.of(sheetContext).pop(),
            child: const Text('থাক, লগ আউট করবো না'),
          ),
        ]),
      ),
    );
  }
}
