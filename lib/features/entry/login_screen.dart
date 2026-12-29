import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/brand/app_logo.dart';

/// Owner (দোকানদার) login only: email + password -> dashboard.
/// Customers choose ক্রেতা on the role screen and use email + OTP instead.
/// Form sits in the owner-home lavender glass card, deep emerald pill CTA.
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
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_rounded,
                      color: AppColors.emeraldDark),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.65),
                    side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.9)),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(child: AppLogo(size: 84)),
              const SizedBox(height: 20),
              const Text('আমার দোকান',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.emeraldDark)),
              const SizedBox(height: 6),
              const Text('মালিক ও কর্মচারী এখান থেকে লগইন করুন',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: AppColors.muted)),
              const SizedBox(height: 32),
              GlassCard(
                tint: AppColors.lavender,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ইমেইল',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.emeraldDark)),
                    const SizedBox(height: 8),
                    TextFormField(
                      initialValue: 'rahim@store.com',
                      keyboardType: TextInputType.emailAddress,
                      decoration:
                          const InputDecoration(hintText: 'আপনার ইমেইল'),
                    ),
                    const SizedBox(height: 20),
                    const Text('পাসওয়ার্ড',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.emeraldDark)),
                    const SizedBox(height: 8),
                    TextFormField(
                      initialValue: 'password',
                      obscureText: _obscure,
                      decoration: InputDecoration(
                        hintText: 'আপনার পাসওয়ার্ড',
                        suffixIcon: IconButton(
                          icon: Icon(
                              _obscure
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.muted),
                          onPressed: () =>
                              setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.limeBarStrong,
                            AppColors.emerald,
                            AppColors.emeraldDark,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.emerald.withValues(alpha: 0.38),
                            blurRadius: 14,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: widget.onLogin,
                          child: const Center(
                            child: Text('লগইন করুন',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Center(
                child: Text('অ্যাকাউন্ট নেই? ফ্রি অ্যাকাউন্ট খুলুন',
                    style: TextStyle(
                        color: AppColors.emerald,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
