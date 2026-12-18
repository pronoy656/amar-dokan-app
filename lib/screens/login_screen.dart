import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

/// Owner (দোকানদার) login only: email + password -> dashboard.
/// Customers choose ক্রেতা on the role screen and use email + OTP instead.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.onLogin, required this.onBack});
  final VoidCallback onLogin;
  final VoidCallback onBack;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_rounded),
                style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.65)),
              ),
            ),
            const SizedBox(height: 12),
            const Center(child: AppLogo(size: 92)),
            const SizedBox(height: 24),
            const Text('আমার দোকান',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('মালিক ও কর্মচারী এখান থেকে লগইন করুন',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: AppColors.muted)),
            const SizedBox(height: 48),
            const Text('ইমেইল',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: 'rahim@store.com',
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(hintText: 'আপনার ইমেইল'),
            ),
            const SizedBox(height: 20),
            const Text('পাসওয়ার্ড',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: 'password',
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: 'আপনার পাসওয়ার্ড',
                suffixIcon: IconButton(
                  icon: Icon(_obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
            const SizedBox(height: 28),
            FilledButton(
                onPressed: widget.onLogin, child: const Text('লগইন করুন')),
            const SizedBox(height: 20),
            const Center(
              child: Text('অ্যাকাউন্ট নেই? ফ্রি অ্যাকাউন্ট খুলুন',
                  style: TextStyle(
                      color: AppColors.emerald, fontWeight: FontWeight.w700)),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
