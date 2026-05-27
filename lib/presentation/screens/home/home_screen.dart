import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:luxe_auto_app/core/constants/app_colors.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:luxe_auto_app/data/datasources/demo_data_source.dart';
import 'package:luxe_auto_app/presentation/providers/auth_provider.dart';
import 'package:luxe_auto_app/presentation/providers/car_providers.dart';
import 'package:luxe_auto_app/presentation/widgets/car_card.dart';
import 'package:luxe_auto_app/presentation/widgets/common_widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final featuredCars = ref.watch(featuredCarsProvider);
    final recentCars = ref.watch(recentCarsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await ref.read(carListProvider.notifier).loadCars();
          },
          child: CustomScrollView(
            slivers: [
              // ─── Custom App Bar ──────────────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getGreeting(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user?.name ?? 'Guest User',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ).animate().fadeIn(duration: 400.ms),
                      
                      // Notification & Avatar
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkCard : AppColors.lightCard,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                              ),
                            ),
                            child: const Icon(Iconsax.notification),
                          ).animate().scale(delay: 200.ms),
                          
                          const SizedBox(width: 12),
                          
                          CircleAvatar(
                            radius: 24,
                            backgroundImage: user?.avatarUrl != null
                                ? NetworkImage(user!.avatarUrl!)
                                : null,
                            backgroundColor: AppColors.accent,
                            child: user?.avatarUrl == null
                                ? Text(
                                    user?.name.substring(0, 1).toUpperCase() ?? 'G',
                                    style: const TextStyle(color: Colors.white),
                                  )
                                : null,
                          ).animate().scale(delay: 300.ms),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Search Bar (Fake) ───────────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                sliver: SliverToBoxAdapter(
                  child: GestureDetector(
                    onTap: () => context.go('/search'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : AppColors.lightCardHover,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Iconsax.search_normal,
                            color: isDark ? AppColors.textMuted : AppColors.textDarkMuted,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppStrings.searchCars,
                            style: TextStyle(
                              color: isDark ? AppColors.textMuted : AppColors.textDarkMuted,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Iconsax.setting_4,
                              size: 16,
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate().slideY(begin: 0.2, end: 0, delay: 100.ms).fadeIn(delay: 100.ms),
                ),
              ),

              // ─── Brands ──────────────────────────────────────────────────
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: AppStrings.popularBrands,
                  actionText: AppStrings.seeAll,
                ).animate().fadeIn(delay: 200.ms),
              ),
              
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: DemoDataSource.brands.length,
                    itemBuilder: (context, index) {
                      final brand = DemoDataSource.brands[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  brand['icon']!,
                                  style: const TextStyle(fontSize: 24),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              brand['name']!,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ).animate().slideX(begin: 0.2, delay: Duration(milliseconds: 200 + (index * 50))).fadeIn();
                    },
                  ),
                ),
              ),

              // ─── Featured Cars ───────────────────────────────────────────
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: AppStrings.featuredCars,
                ).animate().fadeIn(delay: 300.ms),
              ),
              
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 300, // Adjusted height for compact card
                  child: featuredCars.isEmpty
                      ? ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          itemCount: 3,
                          itemBuilder: (context, index) => const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: CarCardShimmer(isCompact: true),
                          ),
                        )
                      : ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          itemCount: featuredCars.length,
                          itemBuilder: (context, index) {
                            final car = featuredCars[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: CarCard(
                                car: car,
                                isCompact: true,
                                onTap: () {
                                  // Navigate to details
                                },
                              ),
                            ).animate().slideX(begin: 0.2, delay: Duration(milliseconds: 300 + (index * 100))).fadeIn();
                          },
                        ),
                ),
              ),

              // ─── Recently Added ──────────────────────────────────────────
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: AppStrings.recentlyAdded,
                  actionText: AppStrings.seeAll,
                ).animate().fadeIn(delay: 400.ms),
              ),
              
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                sliver: recentCars.isEmpty
                    ? SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => const Padding(
                            padding: EdgeInsets.only(bottom: 16),
                            child: CarCardShimmer(),
                          ),
                          childCount: 3,
                        ),
                      )
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final car = recentCars[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: CarCard(
                                car: car,
                                onTap: () {
                                  // Navigate to details
                                },
                              ),
                            ).animate().slideY(begin: 0.2, delay: Duration(milliseconds: 400 + (index * 100))).fadeIn();
                          },
                          childCount: recentCars.length,
                        ),
                      ),
              ),
              
              const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
            ],
          ),
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return AppStrings.goodMorning;
    if (hour < 17) return AppStrings.goodAfternoon;
    return AppStrings.goodEvening;
  }
}
