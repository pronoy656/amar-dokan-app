import 'package:flutter/material.dart';
import '../data/mock_roles_data.dart';
import '../theme/app_theme.dart';
import 'owner_screens.dart' show SubScreen;

/// Owner-only management: staff invites, Pro billing, shop settings.
/// Staff role never sees these entries in আরও.

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SubScreen(
      title: 'কর্মচারী',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('কর্মচারী আমন্ত্রণ (Staff Invite)',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text(
                'কর্মচারীর ইমেইল দিন, আমন্ত্রণের লিংক পাঠানো হবে। কর্মচারী বিক্রি ও বাকি আদায় করতে পারবেন, কিন্তু মালিকের প্যানেল, বিলিং বা মুছে ফেলা পারবেন না।',
                style: TextStyle(fontSize: 14, color: AppColors.muted, height: 1.5)),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                  hintText: 'কর্মচারীর ইমেইল',
                  prefixIcon: Icon(Icons.mail_outline_rounded)),
            ),
            const SizedBox(height: 14),
            FilledButton(
                onPressed: () {}, child: const Text('আমন্ত্রণ পাঠান')),
          ]),
        ),
        const SizedBox(height: 20),
        const Text('বর্তমান কর্মচারী',
            style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        for (final s in mockStaff) ...[
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(children: [
              CircleAvatar(
                radius: 23,
                backgroundColor: AppColors.lime,
                child: Text(s.name.characters.first,
                    style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.emeraldDark)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  Text('${bn(s.phone)} · ${s.since} থেকে',
                      style: const TextStyle(
                          fontSize: 13, color: AppColors.muted)),
                ]),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: AppColors.lime,
                    borderRadius: BorderRadius.circular(999)),
                child: const Text('সক্রিয়',
                    style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.emeraldDark)),
              ),
            ]),
          ),
          const SizedBox(height: 10),
        ],
      ]),
    );
  }
}

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SubScreen(
      title: 'বিলিং ও Pro',
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [
              AppColors.emerald,
              AppColors.emeraldDark,
            ]),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Text('আমার দোকান Pro',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: AppColors.yellow,
                    borderRadius: BorderRadius.circular(999)),
                child: const Text('সক্রিয়',
                    style: TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.w800)),
              ),
            ]),
            const SizedBox(height: 8),
            const Text('মাসে ৳৪৯৯ · মেয়াদ ১৫ জানুয়ারি ২০২৭ পর্যন্ত',
                style: TextStyle(fontSize: 14.5, color: Colors.white70)),
            const SizedBox(height: 18),
            for (final f in [
              'বাকির SMS রিমাইন্ডার পরিশোধের লিংকসহ',
              'প্রতিদিন রাতে মালিকের রিপোর্ট',
              'কর্মচারীর কাজের হিসাব (audit log)',
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(children: [
                  const Icon(Icons.check_circle_rounded,
                      size: 19, color: AppColors.yellow),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(f,
                          style: const TextStyle(
                              fontSize: 14.5, color: Colors.white))),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: 18),
        FilledButton(
            onPressed: () {}, child: const Text('Pro নবায়ন করুন — ৳৪৯৯')),
        const SizedBox(height: 10),
        const Text('বিকাশ, নগদ, রকেট ও কার্ডে পরিশোধ করা যাবে',
            style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
        const SizedBox(height: 22),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('পরিশোধের ইতিহাস',
                style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            for (final (when, method) in [
              ('১৬ ডিসেম্বর ২০২৬', 'বিকাশ'),
              ('১৬ নভেম্বর ২০২৬', 'বিকাশ'),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  Expanded(child: Text('$when · $method')),
                  const Text('৳৪৯৯',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                ]),
              ),
          ]),
        ),
      ]),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SubScreen(
      title: 'দোকানের সেটিংস',
      child: Column(children: [
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('দোকানের নাম',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            TextFormField(initialValue: 'রহিম স্টোর'),
            const SizedBox(height: 16),
            const Text('ঠিকানা',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            TextFormField(initialValue: 'মিরপুর ১০, ঢাকা'),
            const SizedBox(height: 16),
            const Text('মোবাইল নম্বর',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            TextFormField(
                initialValue: '01712-000111',
                keyboardType: TextInputType.phone),
            const SizedBox(height: 20),
            FilledButton(onPressed: () {}, child: const Text('সংরক্ষণ করুন')),
          ]),
        ),
        const SizedBox(height: 16),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Column(children: [
            SwitchListTile(
              value: true,
              onChanged: (_) {},
              title: const Text('কম স্টকের সতর্কতা'),
              subtitle: const Text('পণ্য কমে গেলে জানিয়ে দেবে'),
            ),
            const Divider(height: 1, indent: 16, endIndent: 16),
            SwitchListTile(
              value: true,
              onChanged: (_) {},
              title: const Text('রাতের রিপোর্ট (Pro)'),
              subtitle: const Text('প্রতিদিন রাতে দিনের হিসাব'),
            ),
          ]),
        ),
      ]),
    );
  }
}
