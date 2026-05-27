import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:luxe_auto_app/presentation/widgets/common_widgets.dart';

class AppShell extends ConsumerStatefulWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _currentIndex = 0;

  void _onTap(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/search');
        break;
      case 2:
        context.go('/favorites');
        break;
      case 3:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: AnimatedBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTap,
        items: const [
          BottomNavItem(
            icon: Iconsax.home_2,
            activeIcon: Iconsax.home_25,
            label: 'Home',
          ),
          BottomNavItem(
            icon: Iconsax.search_normal,
            activeIcon: Iconsax.search_normal_1,
            label: 'Search',
          ),
          BottomNavItem(
            icon: Iconsax.heart,
            activeIcon: Iconsax.heart5,
            label: 'Favorites',
          ),
          BottomNavItem(
            icon: Iconsax.profile_circle,
            activeIcon: Iconsax.profile_circle5,
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
