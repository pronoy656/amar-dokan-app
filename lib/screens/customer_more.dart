import 'package:flutter/material.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';
import '../widgets/store_illustration.dart';

/// Customer ইতিহাস: every payment with its generated invoice.
class CustomerHistoryScreen extends StatelessWidget {
  const CustomerHistoryScreen({super.key, required this.records});
  final List<PaymentRecord> records;

  @override
  Widget build(BuildContext context) {
    final totalPaid = records.fold<double>(0, (s, r) => s + r.amount);
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
      const ScreenHeader(
          title: 'পরিশোধের ইতিহাস', subtitle: 'আপনার সব পরিশোধ ও ইনভয়েস'),
      const SizedBox(height: 18),
      GlassCard(
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                color: AppColors.lime,
                borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.receipt_long_outlined,
                color: AppColors.emeraldDark),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('মোট পরিশোধ করেছেন',
                  style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
              Text(taka(totalPaid),
                  style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.emeraldDark)),
            ]),
          ),
          Text('${bn(records.length)}টি ইনভয়েস',
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted)),
        ]),
      ),
      const SizedBox(height: 16),
      for (final record in records) ...[
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
                  style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.emeraldDark)),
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
        const SizedBox(height: 12),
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
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
      ScreenHeader(
          title: 'নোটিফিকেশন',
          subtitle: unread == 0
              ? 'সব পড়া হয়েছে'
              : '${bn(unread)}টি নতুন নোটিফিকেশন'),
      const SizedBox(height: 18),
      for (final item in items) ...[
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
        const SizedBox(height: 12),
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
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
      const ScreenHeader(title: 'আমার প্রোফাইল'),
      const SizedBox(height: 18),
      GlassCard(
        child: Column(children: [
          const CustomerAvatar(size: 92),
          const SizedBox(height: 14),
          Text(mockCustomer.name,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 3),
          Text(mockCustomer.email,
              style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 18),
          Row(children: [
            Expanded(child: _stat(taka(totalDue), 'মোট বাকি', AppColors.danger)),
            const SizedBox(width: 12),
            Expanded(
                child: _stat('${bn(shopCount)}টি', 'দোকানে বাকি',
                    AppColors.emeraldDark)),
          ]),
        ]),
      ),
      const SizedBox(height: 16),
      GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        child: Column(children: [
          _tile(Icons.phone_outlined, 'মোবাইল নম্বর', mockCustomer.phone),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.location_on_outlined, 'ঠিকানা', mockCustomer.area),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.notifications_outlined, 'নোটিফিকেশন', 'চালু আছে'),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.language_outlined, 'ভাষা', 'বাংলা'),
          const Divider(height: 1, color: AppColors.border),
          _tile(Icons.help_outline_rounded, 'সাহায্য', 'প্রশ্ন ও উত্তর'),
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

  Widget _stat(String value, String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(18)),
        child: Column(children: [
          Text(value,
              style: TextStyle(
                  fontSize: 19, fontWeight: FontWeight.w800, color: color)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 12.5, color: AppColors.muted)),
        ]),
      );

  Widget _tile(IconData icon, String title, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
                color: AppColors.lime,
                borderRadius: BorderRadius.circular(13)),
            child: Icon(icon, size: 20, color: AppColors.emeraldDark),
          ),
          const SizedBox(width: 13),
          Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 15.5, fontWeight: FontWeight.w700))),
          Text(value, style: const TextStyle(color: AppColors.muted)),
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
