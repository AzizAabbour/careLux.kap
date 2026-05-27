import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:luxe_auto_app/core/constants/app_colors.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:luxe_auto_app/presentation/providers/auth_provider.dart';
import 'package:luxe_auto_app/presentation/widgets/gradient_button.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (user == null) {
      return const Center(child: Text('Not logged in'));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.profile),
        actions: [
          IconButton(
            icon: const Icon(Iconsax.setting_2),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: user.avatarUrl != null
                        ? NetworkImage(user.avatarUrl!)
                        : null,
                    backgroundColor: AppColors.accent,
                    child: user.avatarUrl == null
                        ? Text(
                            user.name.substring(0, 1).toUpperCase(),
                            style: const TextStyle(fontSize: 40, color: Colors.white),
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark ? AppColors.darkBg : AppColors.lightBg,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Iconsax.edit,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Name & Email
            Text(
              user.name,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              user.email,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            
            const SizedBox(height: 32),
            
            // Menu Items
            _buildMenuSection(
              context,
              title: 'Account',
              items: [
                _MenuItem(
                  icon: Iconsax.user_edit,
                  title: AppStrings.editProfile,
                  onTap: () {},
                ),
                _MenuItem(
                  icon: Iconsax.calendar_tick,
                  title: AppStrings.bookingHistory,
                  onTap: () {},
                ),
                _MenuItem(
                  icon: Iconsax.notification,
                  title: AppStrings.notifications,
                  onTap: () {},
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            _buildMenuSection(
              context,
              title: 'Preferences',
              items: [
                _MenuItem(
                  icon: Iconsax.moon,
                  title: AppStrings.darkMode,
                  trailing: Switch(
                    value: isDark,
                    onChanged: (val) {
                      // Toggle theme
                    },
                  ),
                  onTap: () {},
                ),
                _MenuItem(
                  icon: Iconsax.language_square,
                  title: AppStrings.language,
                  trailing: const Text('English'),
                  onTap: () {},
                ),
              ],
            ),
            
            const SizedBox(height: 40),
            
            GradientButton(
              text: AppStrings.logout,
              icon: Iconsax.logout,
              onPressed: () {
                ref.read(authProvider.notifier).logout();
                context.go('/login');
              },
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context, {required String title, required List<_MenuItem> items}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(item.icon, color: AppColors.accent, size: 20),
                    ),
                    title: Text(item.title),
                    trailing: item.trailing ?? const Icon(Iconsax.arrow_right_3, size: 16),
                    onTap: item.onTap,
                  ),
                  if (index < items.length - 1)
                    Divider(
                      height: 1,
                      indent: 56,
                      color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Widget? trailing;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailing,
  });
}
