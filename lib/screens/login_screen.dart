import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.onLogin});
  final VoidCallback onLogin;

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
          padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
          children: [
            const Center(child: AppLogo(size: 92)),
            const SizedBox(height: 24),
            const Text('আমার দোকান',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('দোকানের হিসাব এখন একদম সহজ',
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
