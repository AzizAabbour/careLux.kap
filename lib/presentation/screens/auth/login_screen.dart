import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:luxe_auto_app/core/constants/app_colors.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:luxe_auto_app/core/utils/validators.dart';
import 'package:luxe_auto_app/presentation/providers/auth_provider.dart';
import 'package:luxe_auto_app/presentation/widgets/glass_container.dart';
import 'package:luxe_auto_app/presentation/widgets/gradient_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    // Bypass validation as requested
    
    setState(() => _isLoading = true);
    
    final email = _emailController.text.isEmpty ? 'guest@example.com' : _emailController.text;
    final password = _passwordController.text.isEmpty ? '123456' : _passwordController.text;
    
    final success = await ref.read(authProvider.notifier).login(
      email,
      password,
    );
    
    if (mounted) {
      setState(() => _isLoading = false);
      if (success) {
        context.go('/home');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: isDark ? AppColors.darkGradient : null,
              color: isDark ? null : AppColors.lightBg,
            ),
          ),
          
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo/Icon
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Iconsax.car5,
                        size: 60,
                        color: AppColors.accent,
                      ),
                    ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
                    
                    const SizedBox(height: 24),
                    
                    Text(
                      AppStrings.welcomeBack,
                      style: Theme.of(context).textTheme.displaySmall,
                    ).animate().slideY(begin: 0.3, end: 0, duration: 400.ms).fadeIn(),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      'Sign in to continue',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: isDark ? AppColors.textMuted : AppColors.textDarkMuted,
                      ),
                    ).animate().slideY(begin: 0.3, end: 0, duration: 400.ms, delay: 100.ms).fadeIn(),
                    
                    const SizedBox(height: 40),
                    
                    // Form inside GlassContainer
                    GlassContainer(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Email Field
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                hintText: AppStrings.email,
                                prefixIcon: Icon(Iconsax.sms),
                              ),
                              // validator: Validators.email,
                            ).animate().slideX(begin: 0.2, end: 0, duration: 400.ms).fadeIn(),
                            
                            const SizedBox(height: 16),
                            
                            // Password Field
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                hintText: AppStrings.password,
                                prefixIcon: const Icon(Iconsax.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Iconsax.eye_slash : Iconsax.eye,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                              // validator: Validators.password,
                            ).animate().slideX(begin: 0.2, end: 0, duration: 400.ms, delay: 100.ms).fadeIn(),
                            
                            const SizedBox(height: 16),
                            
                            // Forgot Password
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {}, // TODO: Implement forgot password
                                child: Text(
                                  AppStrings.forgotPassword,
                                  style: TextStyle(
                                    color: AppColors.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ).animate().fadeIn(delay: 200.ms),
                            
                            const SizedBox(height: 24),
                            
                            // Login Button
                            GradientButton(
                              text: AppStrings.signIn,
                              isLoading: _isLoading,
                              onPressed: _login,
                            ).animate().slideY(begin: 0.2, end: 0, duration: 400.ms, delay: 300.ms).fadeIn(),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Register Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppStrings.dontHaveAccount,
                          style: TextStyle(
                            color: isDark ? AppColors.textMuted : AppColors.textDarkMuted,
                          ),
                        ),
                        TextButton(
                          onPressed: () {}, // TODO: Implement register navigation
                          child: Text(
                            AppStrings.signUp,
                            style: TextStyle(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ).animate().fadeIn(delay: 500.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
