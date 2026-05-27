import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:luxe_auto_app/core/constants/app_colors.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:iconsax/iconsax.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.darkGradient,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.05),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.2),
                      blurRadius: 60,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(
                  Iconsax.car5,
                  size: 80,
                  color: Colors.white,
                ),
              ).animate().scale(duration: 800.ms, curve: Curves.easeOutBack)
               .fadeIn(duration: 600.ms),
              
              const SizedBox(height: 24),
              
              Text(
                AppStrings.appName,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ).animate().slideY(begin: 0.5, end: 0, duration: 600.ms, delay: 300.ms)
               .fadeIn(duration: 600.ms, delay: 300.ms),
              
              const SizedBox(height: 8),
              
              Text(
                AppStrings.appTagline,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textLight,
                  letterSpacing: 1,
                ),
              ).animate().fadeIn(duration: 800.ms, delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }
}
