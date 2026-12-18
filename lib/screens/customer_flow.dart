import 'package:flutter/material.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

/// Customer (ক্রেতা) flow: phone number -> OTP code -> my dues per shop
/// -> pay. Customers never see a shop dashboard, only their own dues.
class CustomerFlow extends StatefulWidget {
  const CustomerFlow({super.key, required this.onExit});
  final VoidCallback onExit;
  @override
  State<CustomerFlow> createState() => _State();
}

enum _Step { phone, otp, dues }

class _State extends State<CustomerFlow> {
  _Step _step = _Step.phone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: switch (_step) {
            _Step.phone => _PhoneStep(
                onSend: () => setState(() => _step = _Step.otp),
                onBack: widget.onExit),
            _Step.otp => _OtpStep(
                onVerify: () => setState(() => _step = _Step.dues),
                onBack: () => setState(() => _step = _Step.phone)),
            _Step.dues => _MyDues(onExit: widget.onExit),
          },
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onBack, required this.title});
  final VoidCallback onBack;
  final String title;
  @override
  Widget build(BuildContext context) => Row(children: [
        IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back_rounded),
          style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.65)),
        ),
        const SizedBox(width: 10),
        Text(title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      ]);
}

class _PhoneStep extends StatelessWidget {
  const _PhoneStep({required this.onSend, required this.onBack});
  final VoidCallback onSend;
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.fromLTRB(24, 20, 24, 24), children: [
      _TopBar(onBack: onBack, title: 'আমার বাকি দেখুন'),
      const SizedBox(height: 44),
      const Center(child: AppLogo(size: 84)),
      const SizedBox(height: 22),
      const Text('আপনার মোবাইল নম্বর দিন',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('দোকানে যে নম্বরে বাকি রাখা আছে, সেই নম্বরে\nএকটি কোড (OTP) পাঠানো হবে।',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: AppColors.muted, height: 1.5)),
      const SizedBox(height: 36),
      const Text('মোবাইল নম্বর',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      TextFormField(
        initialValue: '01712-345678',
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(
            hintText: '01XXXXXXXXX',
            prefixIcon: Icon(Icons.phone_outlined)),
      ),
      const SizedBox(height: 24),
      FilledButton(onPressed: onSend, child: const Text('কোড পাঠান')),
    ]);
  }
}

class _OtpStep extends StatelessWidget {
  const _OtpStep({required this.onVerify, required this.onBack});
  final VoidCallback onVerify;
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.fromLTRB(24, 20, 24, 24), children: [
      _TopBar(onBack: onBack, title: 'কোড বসান'),
      const SizedBox(height: 52),
      const Text('SMS-এ আসা ৬ সংখ্যার কোডটি বসান',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('কোড পাঠানো হয়েছে 01712-345678 নম্বরে',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: AppColors.muted)),
      const SizedBox(height: 36),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        for (final d in ['৪', '৮', '২', '', '', ''])
          SizedBox(
            width: 50,
            child: TextFormField(
              initialValue: d,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              decoration: const InputDecoration(counterText: ''),
            ),
          ),
      ]),
      const SizedBox(height: 28),
      FilledButton(onPressed: onVerify, child: const Text('যাচাই করে বাকি দেখুন')),
      const SizedBox(height: 18),
      const Center(
          child: Text('কোড আসেনি? আবার পাঠান',
              style: TextStyle(
                  color: AppColors.emerald, fontWeight: FontWeight.w700))),
    ]);
  }
}

class _MyDues extends StatelessWidget {
  const _MyDues({required this.onExit});
  final VoidCallback onExit;
  @override
  Widget build(BuildContext context) {
    final total = mockMyDues.fold<double>(0, (s, d) => s + d.due);
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 32), children: [
      _TopBar(onBack: onExit, title: 'আমার বাকি'),
      const SizedBox(height: 20),
      GlassCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('সব দোকান মিলিয়ে মোট বাকি',
              style: TextStyle(fontSize: 14, color: AppColors.muted)),
          const SizedBox(height: 4),
          Text(taka(total),
              style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: AppColors.danger)),
          const SizedBox(height: 4),
          Text('${bn(mockMyDues.length)}টি দোকানে বাকি আছে',
              style: const TextStyle(fontSize: 14, color: AppColors.muted)),
        ]),
      ),
      const SizedBox(height: 18),
      for (final shop in mockMyDues) ...[
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.storefront_outlined,
                    color: AppColors.emeraldDark),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(shop.shop,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w800)),
                      Text('${shop.area} · শেষ কেনাকাটা ${shop.lastBuy}',
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.muted)),
                    ]),
              ),
              Text(taka(shop.due),
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.danger)),
            ]),
            const SizedBox(height: 14),
            for (final item in shop.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(children: [
                  const Icon(Icons.circle, size: 6, color: AppColors.muted),
                  const SizedBox(width: 10),
                  Text(item, style: const TextStyle(fontSize: 14.5)),
                ]),
              ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => _paySheet(context, shop),
              child: Text('${taka(shop.due)} পরিশোধ করুন'),
            ),
          ]),
        ),
        const SizedBox(height: 14),
      ],
      const Center(
          child: Text('পরিশোধ করলে দোকানদার সাথে সাথে দেখতে পাবেন।',
              style: TextStyle(fontSize: 13.5, color: AppColors.muted))),
    ]);
  }

  void _paySheet(BuildContext context, ShopDue shop) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(999))),
          const SizedBox(height: 20),
          Text('${shop.shop}-এ ${taka(shop.due)}',
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('কীভাবে পরিশোধ করবেন বেছে নিন',
              style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 22),
          for (final (name, color) in [
            ('বিকাশ', Color(0xFFE2136E)),
            ('নগদ', Color(0xFFF6921E)),
            ('রকেট', Color(0xFF8C3494)),
            ('ব্যাংক কার্ড', AppColors.emerald),
          ]) ...[
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(children: [
                Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12)),
                    child: Icon(Icons.payments_outlined, color: color)),
                const SizedBox(width: 14),
                Text(name,
                    style: const TextStyle(
                        fontSize: 16.5, fontWeight: FontWeight.w700)),
                const Spacer(),
                const Icon(Icons.chevron_right_rounded,
                    color: AppColors.muted),
              ]),
            ),
            const SizedBox(height: 10),
          ],
        ]),
      ),
    );
  }
}
