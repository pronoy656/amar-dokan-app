import 'package:flutter/material.dart';
import '../../data/mock/mock_roles_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/navigation/customer_nav_bar.dart';

/// Customer due detail + pay flow:
/// due details -> choose bKash/Nagad/Rocket/card -> number & confirm
/// -> success with a generated invoice.
class DueDetailScreen extends StatelessWidget {
  const DueDetailScreen({
    super.key,
    required this.shop,
    required this.variant,
    required this.onPaid,
    required this.onNavTab,
  });
  final ShopDue shop;
  final int variant;
  final ValueChanged<int> onNavTab;

  /// Called with the generated payment record after a successful pay.
  final ValueChanged<PaymentRecord> onPaid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomerNavBar(index: 1, onTap: onNavTab),
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                CustomerTopBar(title: shop.shop),
                const SizedBox(height: 18),
                Row(children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                        color: const [
                          AppColors.yellowSoft,
                          AppColors.lime,
                          AppColors.lavender,
                          AppColors.pinkSoft
                        ][variant % 4],
                        shape: BoxShape.circle),
                    child: const Icon(Icons.storefront_rounded, size: 28, color: AppColors.emeraldDark),
                  ),
                  const SizedBox(width: 13),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(shop.shop, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.emeraldDark)),
                    Text(shop.stall, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                  ])),
                ]),
                const SizedBox(height: 16),
                GlassCard(
                  tint: AppColors.pinkSoft,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const Text('এই দোকানে আপনার মোট বাকি',
                              style: TextStyle(
                                  color: AppColors.muted,
                                  fontWeight: FontWeight.w600)),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                                color: AppColors.lime,
                                borderRadius: BorderRadius.circular(999)),
                            child: Text(
                                shop.due <= 0 ? 'পরিশোধিত' : 'বাকি আছে',
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.emeraldDark)),
                          ),
                        ]),
                        Text(taka(shop.due),
                            style: numStyle(size: 36, color: AppColors.danger)),
                        Text('${shop.area} · শেষ কেনাকাটা ${shop.lastBuy}',
                            style: const TextStyle(
                                fontSize: 13.5, color: AppColors.muted)),
                      ]),
                ),
                const SizedBox(height: 22),
                const SectionTitle(
                    title: 'কী কী কিনেছেন', accent: Color(0xFFF2A65A)),
                const SizedBox(height: 12),
                GlassCard(
                  radius: 20,
                  child: Column(children: [
                    for (var i = 0; i < shop.items.length; i++) ...[
                      Row(children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                              color: const [
                                AppColors.yellowSoft,
                                AppColors.lime,
                                AppColors.lavender,
                                AppColors.pinkSoft
                              ][i % 4],
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.shopping_basket_outlined,
                              size: 19, color: AppColors.emeraldDark),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(shop.items[i],
                                style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600))),
                      ]),
                      if (i != shop.items.length - 1)
                        const Divider(height: 22, color: AppColors.border),
                    ],
                  ]),
                ),
                const SizedBox(height: 22),
                FilledButton(
                  onPressed: shop.due <= 0
                      ? null
                      : () => Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) =>
                                PayMethodScreen(shop: shop, onPaid: onPaid, onNavTab: onNavTab),
                          )),
                  child: Text(shop.due <= 0
                      ? 'কোনো বাকি নেই'
                      : '${taka(shop.due)} পরিশোধ করুন'),
                ),
              ]),
        ),
      ),
    );
  }
}

class CustomerTopBar extends StatelessWidget {
  const CustomerTopBar({super.key, required this.title, this.onBack});
  final String title;
  final VoidCallback? onBack;
  @override
  Widget build(BuildContext context) => Row(children: [
        IconButton(
          onPressed: onBack ?? () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded,
              color: AppColors.emeraldDark),
          style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.65)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(title,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.emeraldDark)),
        ),
      ]);
}

const _methods = <(String, String, Color, IconData)>[
  ('বিকাশ', 'bKash অ্যাকাউন্ট থেকে', Color(0xFFE2136E), Icons.phone_android_rounded),
  ('নগদ', 'Nagad অ্যাকাউন্ট থেকে', Color(0xFFF6921E), Icons.phone_android_rounded),
  ('রকেট', 'Rocket অ্যাকাউন্ট থেকে', Color(0xFF8C3494), Icons.rocket_launch_outlined),
  ('ব্যাংক কার্ড', 'ডেবিট / ক্রেডিট কার্ড', AppColors.emerald, Icons.credit_card_rounded),
];

class PayMethodScreen extends StatelessWidget {
  const PayMethodScreen({super.key, required this.shop, required this.onPaid, required this.onNavTab});
  final ShopDue shop;
  final ValueChanged<PaymentRecord> onPaid;
  final ValueChanged<int> onNavTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomerNavBar(index: 1, onTap: onNavTab),
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                const CustomerTopBar(title: 'পরিশোধ করুন'),
                const SizedBox(height: 20),
                GlassCard(
                  tint: AppColors.lavender,
                  padding: const EdgeInsets.all(20),
                  child: Row(children: [
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(shop.shop,
                                style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.emeraldDark)),
                            Text(shop.area,
                                style: const TextStyle(
                                    fontSize: 13.5, color: AppColors.muted)),
                          ]),
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('মোট বাকি',
                              style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.emerald)),
                          Text(taka(shop.due),
                              style:
                                  numStyle(size: 26, color: AppColors.danger)),
                        ]),
                  ]),
                ),
                const SizedBox(height: 22),
                const SectionTitle(title: 'কীভাবে পরিশোধ করবেন?'),
                const SizedBox(height: 12),
                for (final (name, sub, color, icon) in _methods) ...[
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => PayConfirmScreen(
                          shop: shop, method: name, color: color, onPaid: onPaid, onNavTab: onNavTab),
                    )),
                    child: GlassCard(
                      radius: 20,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(15)),
                          child: Icon(icon, color: color, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(name,
                                    style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w800)),
                                Text(sub,
                                    style: const TextStyle(
                                        fontSize: 13, color: AppColors.muted)),
                              ]),
                        ),
                        const Icon(Icons.chevron_right_rounded,
                            color: AppColors.muted),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                const Center(
                  child: Text('পরিশোধ করলে দোকানদার সাথে সাথে দেখতে পাবেন।',
                      style:
                          TextStyle(fontSize: 13.5, color: AppColors.muted)),
                ),
              ]),
        ),
      ),
    );
  }
}

class PayConfirmScreen extends StatefulWidget {
  const PayConfirmScreen({
    super.key,
    required this.shop,
    required this.method,
    required this.color,
    required this.onPaid,
    required this.onNavTab,
  });
  final ShopDue shop;
  final String method;
  final ValueChanged<int> onNavTab;
  final Color color;
  final ValueChanged<PaymentRecord> onPaid;
  @override
  State<PayConfirmScreen> createState() => _State();
}

class _State extends State<PayConfirmScreen> {
  bool _paying = false;
  final _amount = TextEditingController();
  final _number = TextEditingController(text: '01712-345678');

  @override
  void initState() {
    super.initState();
    _amount.text = bn(widget.shop.due.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _amount.dispose();
    _number.dispose();
    super.dispose();
  }

  /// The amount field is prefilled with Bangla digits, so accept both
  /// Bangla and English digits (and ignore commas/spaces).
  double? get _enteredAmount {
    const bnDigits = '০১২৩৪৫৬৭৮৯';
    final normalized = _amount.text
        .replaceAllMapped(RegExp('[০-৯]'),
            (m) => '${bnDigits.indexOf(m.group(0)!)}')
        .replaceAll(RegExp(r'[,\s]'), '');
    return double.tryParse(normalized);
  }

  bool get _amountValid {
    final amount = _enteredAmount;
    return amount != null && amount > 0 && amount <= widget.shop.due;
  }

  Future<void> _pay() async {
    final amount = _enteredAmount;
    if (amount == null || amount <= 0 || amount > widget.shop.due) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'সঠিক পরিমাণ দিন — সর্বোচ্চ ${taka(widget.shop.due)}')),
      );
      return;
    }
    setState(() => _paying = true);
    // Demo only: real payment goes through SSLCommerz later.
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    final record = PaymentRecord(
      'PAY-${2082 + DateTime.now().second}',
      widget.shop.shop,
      amount,
      widget.method,
      'আজ',
      'পরিশোধিত',
    );
    widget.onPaid(record);
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => PaySuccessScreen(record: record, shop: widget.shop, onNavTab: widget.onNavTab),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final isCard = widget.method == 'ব্যাংক কার্ড';
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomerNavBar(index: 1, onTap: widget.onNavTab),
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                CustomerTopBar(title: '${widget.method}-এ পরিশোধ'),
                const SizedBox(height: 20),
                GlassCard(
                  tint: AppColors.lavender,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.72),
                                shape: BoxShape.circle),
                            child: Icon(
                                isCard
                                    ? Icons.credit_card_rounded
                                    : Icons.phone_android_rounded,
                                size: 36,
                                color: widget.color),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Center(
                          child: Text(
                              '${widget.shop.shop}-এ ${taka(widget.shop.due)} পরিশোধ',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.emeraldDark)),
                        ),
                        const SizedBox(height: 24),
                        Text(isCard ? 'কার্ড নম্বর' : '${widget.method} নম্বর',
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.emeraldDark)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _number,
                          keyboardType: TextInputType.phone,
                          style: numStyle(
                              size: 16,
                              color: AppColors.ink,
                              weight: FontWeight.w700),
                          decoration: InputDecoration(
                            hintText:
                                isCard ? 'কার্ডের নম্বর' : 'মোবাইল নম্বর',
                            prefixIcon: Icon(
                                isCard
                                    ? Icons.credit_card_outlined
                                    : Icons.phone_outlined,
                                color: AppColors.emeraldDark),
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text('পরিমাণ (টাকা)',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.emeraldDark)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _amount,
                          onChanged: (_) => setState(() {}),
                          keyboardType: TextInputType.number,
                          style: numStyle(
                              size: 18, color: AppColors.emeraldDark),
                          decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.payments_outlined,
                                  color: AppColors.emeraldDark)),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                            'পুরো বাকি অথবা আংশিক — যেকোনো পরিমাণ দিতে পারবেন।',
                            style: TextStyle(
                                fontSize: 13, color: AppColors.muted)),
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: _paying ? null : _pay,
                          child: _paying
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2.6, color: Colors.white))
                              : Text(_amountValid
                                  ? '${taka(_enteredAmount!)} পরিশোধ নিশ্চিত করুন'
                                  : 'পরিশোধ নিশ্চিত করুন'),
                        ),
                      ]),
                ),
              ]),
        ),
      ),
    );
  }
}

class PaySuccessScreen extends StatelessWidget {
  const PaySuccessScreen({super.key, required this.record, required this.shop, required this.onNavTab});
  final PaymentRecord record;
  final ShopDue shop;
  final ValueChanged<int> onNavTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomerNavBar(index: 1, onTap: onNavTab),
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
              children: [
                Center(
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.limeBarStrong,
                            AppColors.emerald,
                            AppColors.emeraldDark
                          ]),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.9),
                          width: 1.4),
                      boxShadow: [
                        BoxShadow(
                            color:
                                AppColors.emerald.withValues(alpha: 0.38),
                            blurRadius: 20,
                            offset: const Offset(0, 8)),
                      ],
                    ),
                    child: const Icon(Icons.check_rounded,
                        size: 52, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text('পরিশোধ সফল হয়েছে!',
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          color: AppColors.emeraldDark)),
                ),
                const SizedBox(height: 6),
                Center(
                  child: Text(
                      '${shop.shop}-এ ${record.method}-এ ${taka(record.amount)} পৌঁছে গেছে।',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.muted)),
                ),
                const SizedBox(height: 26),
                // Generated invoice
                GlassCard(
                  tint: AppColors.lavender,
                  padding: const EdgeInsets.all(20),
                  child: Column(children: [
                    Row(children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                            color: AppColors.lime,
                            borderRadius: BorderRadius.circular(13)),
                        child: const Icon(Icons.receipt_long_outlined,
                            size: 21, color: AppColors.emeraldDark),
                      ),
                      const SizedBox(width: 11),
                      const Text('ইনভয়েস',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: AppColors.emeraldDark)),
                      const Spacer(),
                      Text(bn(record.invoiceNo),
                          style: numStyle(
                              size: 13.5,
                              color: AppColors.muted,
                              weight: FontWeight.w700)),
                    ]),
                    const Divider(height: 26, color: AppColors.border),
                    _row('দোকান', shop.shop),
                    _row('পরিশোধের মাধ্যম', record.method),
                    _row('তারিখ', record.when),
                    _row('অবস্থা', record.status),
                    const Divider(height: 26, color: AppColors.border),
                    Row(children: [
                      const Text('মোট পরিশোধ',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w800)),
                      const Spacer(),
                      Text(taka(record.amount),
                          style: numStyle(
                              size: 22, color: AppColors.emeraldDark)),
                    ]),
                  ]),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                  child: const Text('হোমে ফিরুন'),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text('এই ইনভয়েস লেনদেন ট্যাবে সংরক্ষিত থাকবে।',
                      style:
                          TextStyle(fontSize: 13.5, color: AppColors.muted)),
                ),
              ]),
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(children: [
          Text(label, style: const TextStyle(color: AppColors.muted)),
          const Spacer(),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ]),
      );
}
