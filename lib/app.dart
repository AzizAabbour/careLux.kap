import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/core/router/app_router.dart';
import 'package:luxe_auto_app/core/theme/app_theme.dart';
import 'package:luxe_auto_app/presentation/providers/theme_provider.dart';

class LuxeAutoApp extends ConsumerWidget {
  const LuxeAutoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeProvider);

    return MaterialApp.router(
      title: 'LuxeAuto',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
