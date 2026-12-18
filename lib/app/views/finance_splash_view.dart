import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/finance_splash_controller.dart';

class FinanceSplashView extends GetView<FinanceSplashController> {
  const FinanceSplashView({super.key});

  @override
  Widget build(BuildContext context) {
    const navyBlue = Color(0xFF142D4E);

    return Scaffold(
      backgroundColor: navyBlue,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 55,
                  color: navyBlue,
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'ARAIQA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'FINANCE',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                  letterSpacing: 5,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Smart Financial Management',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 45),
              const SizedBox(
                height: 28,
                width: 28,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}