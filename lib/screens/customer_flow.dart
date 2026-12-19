import 'package:flutter/material.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/customer_nav_bar.dart';
import '../widgets/store_illustration.dart' show CustomerAvatar;
import '../widgets/village_scene.dart';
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



/// Signed-in customer app: হোম · দোকানসমূহ · লেনদেন · প্রোফাইল.
/// Notifications open from the top bell. Paying updates dues,
/// transactions and notifications together.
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
  double get _totalPaid => _history.fold(0, (s, r) => s + r.amount);
  int get _unread => _notifications.where((n) => n.unread).length;

  void _onPaid(PaymentRecord record) {
    setState(() {
      final i = _dues.indexWhere((d) => d.shop == record.shop);
      if (i >= 0) {
        final d = _dues[i];
        _dues[i] = ShopDue(d.shop, d.area, d.stall, 0, d.lastBuy, d.items);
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

  void _goTab(int i) {
    Navigator.of(context).popUntil((r) => r.isFirst);
    setState(() => _tab = i);
  }

  void _openDue(int i) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DueDetailScreen(
          shop: _dues[i], variant: i, onPaid: _onPaid, onNavTab: _goTab),
    ));
  }

  void _openNotifications() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => Scaffold(
        body: GlassBackground(
          child: SafeArea(
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: _TopBar(
                    onBack: () => Navigator.of(context).pop(),
                    title: 'নোটিফিকেশন'),
              ),
              Expanded(child: CustomerNotificationsScreen(items: _notifications)),
            ]),
          ),
        ),
        bottomNavigationBar: CustomerNavBar(index: -1, onTap: _goTab),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _CustomerHome(
        dues: _dues,
        totalDue: _totalDue,
        totalPaid: _totalPaid,
        history: _history,
        unread: _unread,
        onAvatar: () => setState(() => _tab = 3),
        onBell: _openNotifications,
        onShop: _openDue,
        onSeeAllDues: () => setState(() => _tab = 1),
        onSeeHistory: () => setState(() => _tab = 2),
      ),
      _CustomerDues(dues: _dues, totalDue: _totalDue, onShop: _openDue),
      CustomerHistoryScreen(records: _history),
      CustomerProfileScreen(
        totalDue: _totalDue,
        shopCount: _dues.where((d) => d.due > 0).length,
        onLogout: widget.onLogout,
      ),
    ];
    return Stack(children: [
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(
                    begin: const Offset(0.03, 0), end: Offset.zero)
                .animate(anim),
            child: child,
          ),
        ),
        child: KeyedSubtree(key: ValueKey(_tab), child: pages[_tab]),
      ),
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: CustomerNavBar(
            index: _tab, onTap: (i) => setState(() => _tab = i)),
      ),
    ]);
  }
}

class _CustomerHome extends StatelessWidget {
  const _CustomerHome({
    required this.dues,
    required this.totalDue,
    required this.totalPaid,
    required this.history,
    required this.unread,
    required this.onAvatar,
    required this.onBell,
    required this.onShop,
    required this.onSeeAllDues,
    required this.onSeeHistory,
  });
  final List<ShopDue> dues;
  final double totalDue;
  final double totalPaid;
  final List<PaymentRecord> history;
  final int unread;
  final VoidCallback onAvatar;
  final VoidCallback onBell;
  final ValueChanged<int> onShop;
  final VoidCallback onSeeAllDues;
  final VoidCallback onSeeHistory;

  @override
  Widget build(BuildContext context) {
    // Truly clean minimal home: whitespace, one total-due card,
    // simple shop rows. No clutter, no gradients, no extra cards.
    return ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
        children: [
          Row(children: [
            InkWell(
              onTap: onAvatar,
              borderRadius: BorderRadius.circular(999),
              child: const CustomerAvatar(size: 44),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('আসসালামু আলাইকুম',
                        style:
                            TextStyle(fontSize: 13, color: AppColors.muted)),
                    Text(mockCustomer.name,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800)),
                  ]),
            ),
            Stack(clipBehavior: Clip.none, children: [
              IconButton(
                onPressed: onBell,
                icon: const Icon(Icons.notifications_outlined, size: 22),
              ),
              if (unread > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    width: 15,
                    height: 15,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                        color: AppColors.danger, shape: BoxShape.circle),
                    child: Text(bn(unread),
                        style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            color: Colors.white)),
                  ),
                ),
            ]),
          ]),
          const SizedBox(height: 22),
          // Full-width total-due card over a 2D village scenario
          // that changes with the time of day.
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SizedBox(
              height: 196,
              child: Stack(children: [
                const Positioned.fill(child: VillageScene()),
                Positioned(
                  left: 18, right: 18, bottom: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.68),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.95), width: 1.4),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 24, offset: const Offset(0, 10))],
                    ),
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('${dayGreeting(dayPartNow())} · মোট বাকি',
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.muted)),
                          Text(taka(totalDue), style: numStyle(size: 34, color: AppColors.emeraldDark)),
                        ]),
                      ),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text('${bn(dues.where((d) => d.due > 0).length)}টি দোকানে',
                            style: numStyle(size: 13, color: AppColors.muted, weight: FontWeight.w700)),
                        const SizedBox(height: 3),
                        Text('পরিশোধ ${taka(totalPaid)}',
                            style: numStyle(size: 13, color: AppColors.emerald, weight: FontWeight.w700)),
                      ]),
                    ]),
                  ),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 28),
          SectionTitle(
            title: 'দোকানসমূহ',
            accent: const Color(0xFF8B7BC7),
            trailing: TextButton(onPressed: onSeeAllDues, child: const Text('সব দেখুন')),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < dues.length; i++) ...[
            _SimpleShopRow(shop: dues[i], variant: i, onTap: () => onShop(i)),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 36),
          SectionTitle(
            title: 'সাম্প্রতিক লেনদেন',
            accent: AppColors.emerald,
            trailing: TextButton(onPressed: onSeeHistory, child: const Text('সব লেনদেন')),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < history.take(2).length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(children: [
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(history[i].shop,
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text('${history[i].method} · ${history[i].when}',
                            style: const TextStyle(
                                fontSize: 12.5, color: AppColors.muted)),
                      ]),
                ),
                Text(taka(history[i].amount),
                    style: numStyle(size: 16, color: AppColors.emeraldDark)),
              ]),
            ),
            if (i == 0) const Divider(height: 1, color: Color(0xFFECE5D8)),
          ],
        ]);
  }
}

/// One clean shop row: avatar, name, stall, due. Nothing else.
class _SimpleShopRow extends StatelessWidget {
  const _SimpleShopRow(
      {required this.shop, required this.variant, required this.onTap});
  final ShopDue shop;
  final int variant;
  final VoidCallback onTap;

  static const _colors = <Color>[
    Color(0xFFD9EAD3),
    Color(0xFFFCE5CD),
    Color(0xFFD9D2E9),
    Color(0xFFF4CCCC),
  ];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: GlassCard(
        radius: 22,
        tint: _colors[variant % _colors.length],
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _colors[variant % _colors.length],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.storefront_rounded,
                size: 23, color: AppColors.emeraldDark),
          ),
          const SizedBox(width: 14),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(shop.shop,
                  style: const TextStyle(
                      fontSize: 15.5, fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(shop.stall,
                  style:
                      const TextStyle(fontSize: 12.5, color: AppColors.muted)),
            ]),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(taka(shop.due),
                style: numStyle(
                    size: 17,
                    color: shop.due <= 0
                        ? AppColors.emeraldDark
                        : AppColors.danger)),
            const SizedBox(height: 2),
            Text(shop.due <= 0 ? 'পরিশোধিত' : 'বাকি',
                style:
                    const TextStyle(fontSize: 11.5, color: AppColors.muted)),
          ]),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded,
              size: 20, color: AppColors.muted),
        ]),
      ),
    );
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
          title: 'দোকানসমূহ', subtitle: 'যেসব দোকানে আপনার বাকি আছে'),
      const SizedBox(height: 16),
      GlassCard(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('মোট বাকি',
                  style: TextStyle(fontSize: 13, color: AppColors.muted)),
              Text(taka(totalDue),
                  style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.danger)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
            decoration: BoxDecoration(
                color: AppColors.pinkSoft,
                borderRadius: BorderRadius.circular(999)),
            child: Text('${bn(dues.where((d) => d.due > 0).length)}টি দোকান',
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: AppColors.danger)),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      for (var i = 0; i < dues.length; i++) ...[
        ShopDueCard(shop: dues[i], variant: i, detailed: true, onTap: () => onShop(i)),
        const SizedBox(height: 12),
      ],
      const Center(
        child: Text('পরিশোধ করলে দোকানদার সাথে সাথে দেখতে পাবেন।',
            style: TextStyle(fontSize: 13, color: AppColors.muted)),
      ),
    ]);
  }
}

/// Avatar-style shop card: shop avatar, name, stall/place, items
/// bought and total due — no big store picture.
class ShopDueCard extends StatelessWidget {
  const ShopDueCard({
    super.key,
    required this.shop,
    required this.variant,
    required this.onTap,
    this.detailed = false,
  });
  final ShopDue shop;
  final int variant;
  final VoidCallback onTap;
  final bool detailed;

  static const _avatarColors = <Color>[
    Color(0xFFD9EAD3),
    Color(0xFFFCE5CD),
    Color(0xFFD9D2E9),
    Color(0xFFF4CCCC),
  ];

  @override
  Widget build(BuildContext context) {
    final paid = shop.due <= 0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        radius: 22,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _avatarColors[variant % _avatarColors.length],
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.storefront_rounded,
                  size: 26, color: AppColors.emeraldDark),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(shop.shop,
                        style: const TextStyle(
                            fontSize: 16.5, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 1),
                    Text(shop.stall,
                        style: const TextStyle(
                            fontSize: 12.5, color: AppColors.muted)),
                    Text('শেষ কেনাকাটা ${shop.lastBuy}',
                        style: const TextStyle(
                            fontSize: 12.5, color: AppColors.muted)),
                  ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(taka(shop.due),
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: paid ? AppColors.emeraldDark : AppColors.danger)),
              Text(paid ? 'পরিশোধিত' : 'মোট বাকি',
                  style:
                      const TextStyle(fontSize: 11.5, color: AppColors.muted)),
            ]),
          ]),
          const SizedBox(height: 12),
          Wrap(spacing: 7, runSpacing: 7, children: [
            for (final item in (detailed ? shop.items : shop.items.take(3)))
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(999)),
                child: Text(item, style: const TextStyle(fontSize: 12)),
              ),
            if (!detailed && shop.items.length > 3)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(999)),
                child: Text('আরো ${bn(shop.items.length - 3)}টি',
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700)),
              ),
          ]),
          const SizedBox(height: 13),
          SizedBox(
            height: 42,
            child: FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(42)),
              child: Text(paid ? 'বিস্তারিত দেখুন' : '${taka(shop.due)} পরিশোধ করুন'),
            ),
          ),
        ]),
      ),
    );
  }
}
