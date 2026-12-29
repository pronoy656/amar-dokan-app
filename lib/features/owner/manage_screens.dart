import 'package:flutter/material.dart';
import '../../data/mock/mock_roles_data.dart';
import '../../theme/app_theme.dart';
import 'owner_screens.dart' show SubScreen;

/// Owner-only management: staff invites, Pro billing, shop settings.
/// Staff role never sees these entries in আরও.

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return SubScreen(
      title: 'কর্মচারী',
      subtitle: 'আমন্ত্রণ ও কর্মচারীর তালিকা',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        GlassCard(
          tint: AppColors.lavender,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionTitle(title: 'কর্মচারী আমন্ত্রণ (Staff Invite)'),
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
        const SizedBox(height: 22),
        const SectionTitle(title: 'বর্তমান কর্মচারী', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        for (var i = 0; i < mockStaff.length; i++) ...[
          GlassCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const [
                  AppColors.lime,
                  AppColors.yellowSoft,
                  AppColors.lavender,
                  AppColors.pinkSoft,
                ][i % 4],
                child: Text(mockStaff[i].name.characters.first,
                    style: numStyle(size: 16, color: AppColors.emeraldDark)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(mockStaff[i].name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  Text('${bn(mockStaff[i].phone)}\n${mockStaff[i].since} থেকে',
                      style: numStyle(
                          size: 13,
                          color: AppColors.muted,
                          weight: FontWeight.w700)),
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
      subtitle: 'সাবস্ক্রিপশন ও পরিশোধের ইতিহাস',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
            Text('মাসে ৳৪৯৯ · মেয়াদ ১৫ জানুয়ারি ২০২৭ পর্যন্ত',
                style: numStyle(
                    size: 14.5,
                    color: Colors.white70,
                    weight: FontWeight.w700)),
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
        SizedBox(
          width: double.infinity,
          child: FilledButton(
              onPressed: () {}, child: const Text('Pro নবায়ন করুন — ৳৪৯৯')),
        ),
        const SizedBox(height: 10),
        const Text('বিকাশ, নগদ, রকেট ও কার্ডে পরিশোধ করা যাবে',
            style: TextStyle(fontSize: 13.5, color: AppColors.muted)),
        const SizedBox(height: 22),
        const SectionTitle(title: 'পরিশোধের ইতিহাস', accent: Color(0xFFF2A65A)),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final (date, method) in [
              ('১৬ ডিসেম্বর ২০২৬', 'বিকাশ'),
              ('১৬ নভেম্বর ২০২৬', 'বিকাশ'),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  Expanded(
                      child: Text('$date · $method',
                          style: numStyle(size: 14.5, weight: FontWeight.w700))),
                  Text('৳৪৯৯', style: numStyle(size: 15)),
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
      subtitle: 'দোকানের তথ্য ও সতর্কতা',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'দোকানের তথ্য'),
        const SizedBox(height: 12),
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
                style: numStyle(size: 15.5, weight: FontWeight.w700),
                keyboardType: TextInputType.phone),
            const SizedBox(height: 20),
            FilledButton(onPressed: () {}, child: const Text('সংরক্ষণ করুন')),
          ]),
        ),
        const SizedBox(height: 22),
        const SectionTitle(title: 'সতর্কতা ও রিপোর্ট', accent: Color(0xFF0B6350)),
        const SizedBox(height: 12),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Column(children: [
            SwitchListTile(
              value: true,
              activeThumbColor: AppColors.emerald,
              onChanged: (_) {},
              title: const Text('কম স্টকের সতর্কতা'),
              subtitle: const Text('পণ্য কমে গেলে জানিয়ে দেবে'),
            ),
            const Divider(height: 1, indent: 16, endIndent: 16),
            SwitchListTile(
              value: true,
              activeThumbColor: AppColors.emerald,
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
