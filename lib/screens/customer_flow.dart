import 'dart:ui';
import 'package:flutter/material.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/store_illustration.dart';
import 'customer_more.dart';
import 'customer_pay.dart';

/// Customer (ক্রেতা) flow: email -> OTP -> customer app with home,
/// dues, payment history, notifications and profile tabs.
class CustomerFlow extends StatefulWidget {
  const CustomerFlow({super.key, required this.onExit});
  final VoidCallback onExit;
  @override
  State<CustomerFlow> createState() => _State();
}

enum _Step { email, otp, app }

class _State extends State<CustomerFlow> {
  _Step _step = _Step.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: switch (_step) {
            _Step.email => _EmailStep(
                onSend: () => setState(() => _step = _Step.otp),
                onBack: widget.onExit),
            _Step.otp => _OtpStep(
                onVerify: () => setState(() => _step = _Step.app),
                onBack: () => setState(() => _step = _Step.email)),
            _Step.app => _CustomerApp(onLogout: widget.onExit),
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

class _EmailStep extends StatelessWidget {
  const _EmailStep({required this.onSend, required this.onBack});
  final VoidCallback onSend;
  final VoidCallback onBack;
  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.fromLTRB(24, 20, 24, 24), children: [
      _TopBar(onBack: onBack, title: 'আমার বাকি দেখুন'),
      const SizedBox(height: 44),
      const Center(child: AppLogo(size: 84)),
      const SizedBox(height: 22),
      const Text('আপনার ইমেইল দিন',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('দোকানে যে ইমেইলে বাকি রাখা আছে, সেই ইমেইলে\nএকটি কোড (OTP) পাঠানো হবে।',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: AppColors.muted, height: 1.5)),
      const SizedBox(height: 36),
      const Text('ইমেইল',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      TextFormField(
        initialValue: 'karim@email.com',
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
            hintText: 'আপনার ইমেইল',
            prefixIcon: Icon(Icons.email_outlined)),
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
      const Text('ইমেইলে আসা ৬ সংখ্যার কোডটি বসান',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('কোড পাঠানো হয়েছে karim@email.com ইমেইলে',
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


/// Signed-in customer app: হোম · বাকি · ইতিহাস · নোটিফিকেশন · প্রোফাইল.
/// Paying a due updates the dues, history and notifications together.
class _CustomerApp extends StatefulWidget {
  const _CustomerApp({required this.onLogout});
  final VoidCallback onLogout;
  @override
  State<_CustomerApp> createState() => _CustomerAppState();
}

class _CustomerAppState extends State<_CustomerApp> {
  int _tab = 0;
  final List<ShopDue> _dues = List.of(mockMyDues);
  final List<PaymentRecord> _history = List.of(mockPaymentHistory);
  final List<CustomerNotification> _notifications =
      List.of(mockCustomerNotifications);

  double get _totalDue => _dues.fold(0, (s, d) => s + d.due);
  int get _unread => _notifications.where((n) => n.unread).length;

  void _onPaid(PaymentRecord record) {
    setState(() {
      final i = _dues.indexWhere((d) => d.shop == record.shop);
      if (i >= 0) {
        final d = _dues[i];
        _dues[i] = ShopDue(d.shop, d.area, 0, d.lastBuy, d.items);
      }
      _history.insert(0, record);
      _notifications.insert(
          0,
          CustomerNotification(
              'পরিশোধ সফল হয়েছে',
              '${record.shop}-এ ${record.method}-এ ${taka(record.amount)} পরিশোধ হয়েছে। ইনভয়েস ${bn(record.invoiceNo)}',
              'এখনই',
              true,
              'পরিশোধ'));
    });
  }

  void _openDue(int i) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) =>
          DueDetailScreen(shop: _dues[i], variant: i, onPaid: _onPaid),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      IndexedStack(index: _tab, children: [
        _CustomerHome(
          dues: _dues,
          totalDue: _totalDue,
          unread: _unread,
          onAvatar: () => setState(() => _tab = 4),
          onBell: () => setState(() => _tab = 3),
          onShop: _openDue,
          onSeeAllDues: () => setState(() => _tab = 1),
        ),
        _CustomerDues(dues: _dues, totalDue: _totalDue, onShop: _openDue),
        CustomerHistoryScreen(records: _history),
        CustomerNotificationsScreen(items: _notifications),
        CustomerProfileScreen(
          totalDue: _totalDue,
          shopCount: _dues.where((d) => d.due > 0).length,
          onLogout: widget.onLogout,
        ),
      ]),
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: _CustomerNavBar(
          index: _tab,
          unread: _unread,
          onTap: (i) => setState(() => _tab = i),
        ),
      ),
    ]);
  }
}

class _CustomerHome extends StatelessWidget {
  const _CustomerHome({
    required this.dues,
    required this.totalDue,
    required this.unread,
    required this.onAvatar,
    required this.onBell,
    required this.onShop,
    required this.onSeeAllDues,
  });
  final List<ShopDue> dues;
  final double totalDue;
  final int unread;
  final VoidCallback onAvatar;
  final VoidCallback onBell;
  final ValueChanged<int> onShop;
  final VoidCallback onSeeAllDues;

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
      // Avatar header: tap the avatar for profile, bell for notifications.
      Row(children: [
        InkWell(
          onTap: onAvatar,
          borderRadius: BorderRadius.circular(999),
          child: const CustomerAvatar(size: 56),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('আসসালামু আলাইকুম,',
                style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
            Text(mockCustomer.name,
                style: const TextStyle(
                    fontSize: 19, fontWeight: FontWeight.w800)),
          ]),
        ),
        Stack(children: [
          IconButton(
            onPressed: onBell,
            icon: const Icon(Icons.notifications_outlined),
            style: IconButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.65)),
          ),
          if (unread > 0)
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                    color: AppColors.danger,
                    borderRadius: BorderRadius.circular(999)),
                child: Text(bn(unread),
                    style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
              ),
            ),
        ]),
      ]),
      const SizedBox(height: 20),
      GlassCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('সব দোকান মিলিয়ে আপনার মোট বাকি',
              style: TextStyle(fontSize: 14, color: AppColors.muted)),
          const SizedBox(height: 4),
          Text(taka(totalDue),
              style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: AppColors.danger)),
          const SizedBox(height: 4),
          Text(
              totalDue <= 0
                  ? 'কোনো বাকি নেই, সব পরিশোধিত'
                  : '${bn(dues.where((d) => d.due > 0).length)}টি দোকানে বাকি আছে',
              style: const TextStyle(fontSize: 14, color: AppColors.muted)),
          const SizedBox(height: 16),
          FilledButton(
              onPressed: onSeeAllDues, child: const Text('বাকি দেখুন ও পরিশোধ করুন')),
        ]),
      ),
      const SizedBox(height: 22),
      Row(children: [
        const Expanded(
          child: Text('যেসব দোকানে বাকি আছে',
              style: TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800)),
        ),
        TextButton(onPressed: onSeeAllDues, child: const Text('সব দেখুন')),
      ]),
      const SizedBox(height: 6),
      for (var i = 0; i < dues.length; i++) ...[
        _ShopDueCard(shop: dues[i], variant: i, onTap: () => onShop(i)),
        const SizedBox(height: 14),
      ],
    ]);
  }
}

class _CustomerDues extends StatelessWidget {
  const _CustomerDues(
      {required this.dues, required this.totalDue, required this.onShop});
  final List<ShopDue> dues;
  final double totalDue;
  final ValueChanged<int> onShop;

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
      const ScreenHeader(
          title: 'আমার বাকি', subtitle: 'দোকান অনুযায়ী বাকি ও পরিশোধ'),
      const SizedBox(height: 18),
      GlassCard(
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('মোট বাকি',
                  style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
              Text(taka(totalDue),
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.danger)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
                color: AppColors.pinkSoft,
                borderRadius: BorderRadius.circular(999)),
            child: Text('${bn(dues.where((d) => d.due > 0).length)}টি দোকান',
                style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.danger)),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      for (var i = 0; i < dues.length; i++) ...[
        _ShopDueCard(shop: dues[i], variant: i, detailed: true, onTap: () => onShop(i)),
        const SizedBox(height: 14),
      ],
      const Center(
        child: Text('পরিশোধ করলে দোকানদার সাথে সাথে দেখতে পাবেন।',
            style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
      ),
    ]);
  }
}

/// Shop card with a demo storefront image, due amount and pay action.
class _ShopDueCard extends StatelessWidget {
  const _ShopDueCard({
    required this.shop,
    required this.variant,
    required this.onTap,
    this.detailed = false,
  });
  final ShopDue shop;
  final int variant;
  final VoidCallback onTap;
  final bool detailed;

  @override
  Widget build(BuildContext context) {
    final paid = shop.due <= 0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          StoreIllustration(variant: variant),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(shop.shop,
                          style: const TextStyle(
                              fontSize: 17.5, fontWeight: FontWeight.w800)),
                      Text('${shop.area} · শেষ কেনাকাটা ${shop.lastBuy}',
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.muted)),
                    ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text(paid ? taka(0) : taka(shop.due),
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color:
                            paid ? AppColors.emeraldDark : AppColors.danger)),
                Text(paid ? 'পরিশোধিত' : 'বাকি আছে',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.muted)),
              ]),
            ]),
          ),
          if (detailed) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Wrap(spacing: 8, runSpacing: 8, children: [
                for (final item in shop.items)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(999)),
                    child: Text(item, style: const TextStyle(fontSize: 12.5)),
                  ),
              ]),
            ),
          ],
          const SizedBox(height: 14),
          FilledButton(
            onPressed: onTap,
            child: Text(paid ? 'বিস্তারিত দেখুন' : '${taka(shop.due)} পরিশোধ করুন'),
          ),
        ]),
      ),
    );
  }
}

/// Frosted glass bottom navigation for the customer:
/// হোম · বাকি · ইতিহাস · নোটিফিকেশন · প্রোফাইল.
class _CustomerNavBar extends StatelessWidget {
  const _CustomerNavBar(
      {required this.index, required this.unread, required this.onTap});
  final int index;
  final int unread;
  final ValueChanged<int> onTap;

  static const _items = <(IconData, IconData, String)>[
    (Icons.home_outlined, Icons.home_rounded, 'হোম'),
    (Icons.menu_book_outlined, Icons.menu_book_rounded, 'বাকি'),
    (Icons.receipt_long_outlined, Icons.receipt_long_rounded, 'ইতিহাস'),
    (Icons.notifications_outlined, Icons.notifications_rounded, 'নোটিফিকেশন'),
    (Icons.person_outline_rounded, Icons.person_rounded, 'প্রোফাইল'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              height: 74,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.52),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                    color: Colors.white.withValues(alpha: 0.9), width: 1.2),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.emeraldDark.withValues(alpha: 0.14),
                      blurRadius: 28,
                      offset: const Offset(0, 12)),
                ],
              ),
              child: Row(children: [
                for (var i = 0; i < _items.length; i++)
                  Expanded(child: _tab(i)),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(int i) {
    final active = i == index;
    final (icon, activeIcon, label) = _items[i];
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: () => onTap(i),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Stack(clipBehavior: Clip.none, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            width: 48,
            height: 34,
            decoration: BoxDecoration(
              gradient: active
                  ? const LinearGradient(
                      colors: [Color(0xFF0E7A5F), AppColors.emerald])
                  : null,
              color: active ? null : Colors.white.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(999),
              boxShadow: active
                  ? [
                      BoxShadow(
                          color: AppColors.emerald.withValues(alpha: 0.35),
                          blurRadius: 14,
                          offset: const Offset(0, 6))
                    ]
                  : null,
            ),
            child: Icon(active ? activeIcon : icon,
                size: 20, color: active ? Colors.white : AppColors.muted),
          ),
          if (i == 3 && unread > 0)
            Positioned(
              right: -3,
              top: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                    color: AppColors.danger,
                    borderRadius: BorderRadius.circular(999)),
                child: Text(bn(unread),
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
              ),
            ),
        ]),
        const SizedBox(height: 3),
        Text(label,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: active ? AppColors.emeraldDark : AppColors.muted)),
      ]),
    );
  }
}
