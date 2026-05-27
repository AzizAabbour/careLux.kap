import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/presentation/providers/auth_provider.dart';
import 'package:luxe_auto_app/presentation/screens/splash/splash_screen.dart';
import 'package:luxe_auto_app/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:luxe_auto_app/presentation/screens/auth/login_screen.dart';
import 'package:luxe_auto_app/presentation/screens/shell/app_shell.dart';
import 'package:luxe_auto_app/presentation/screens/home/home_screen.dart';
import 'package:luxe_auto_app/presentation/screens/search/search_screen.dart';
import 'package:luxe_auto_app/presentation/screens/favorites/favorites_screen.dart';
import 'package:luxe_auto_app/presentation/screens/profile/profile_screen.dart';
import 'package:luxe_auto_app/presentation/screens/car_details/car_details_screen.dart';
import 'package:luxe_auto_app/presentation/screens/admin/admin_screen.dart';
import 'package:luxe_auto_app/presentation/screens/notifications/notifications_screen.dart';
import 'package:luxe_auto_app/presentation/screens/booking/booking_screen.dart';
import 'package:luxe_auto_app/presentation/providers/car_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (context, state) => const NoTransitionPage(child: HomeScreen()),
          ),
          GoRoute(
            path: '/search',
            name: 'search',
            pageBuilder: (context, state) => const NoTransitionPage(child: SearchScreen()),
          ),
          GoRoute(
            path: '/favorites',
            name: 'favorites',
            pageBuilder: (context, state) => const NoTransitionPage(child: FavoritesScreen()),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) => const NoTransitionPage(child: ProfileScreen()),
          ),
        ],
      ),
      GoRoute(
        path: '/car_details',
        name: 'car_details',
        builder: (context, state) {
          final carId = state.extra as String;
          final car = ref.read(carListProvider).firstWhere((c) => c.id == carId);
          return CarDetailsScreen(car: car);
        },
      ),
      GoRoute(
        path: '/admin',
        name: 'admin',
        builder: (context, state) => const AdminScreen(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/booking_history',
        name: 'booking_history',
        builder: (context, state) => const BookingScreen(),
      ),
    ],
  );
});
