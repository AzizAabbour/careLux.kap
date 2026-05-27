import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax/iconsax.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:luxe_auto_app/core/constants/app_colors.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:luxe_auto_app/core/utils/formatters.dart';
import 'package:luxe_auto_app/data/models/car_model.dart';
import 'package:luxe_auto_app/presentation/providers/favorites_provider.dart';
import 'package:luxe_auto_app/presentation/widgets/glass_container.dart';
import 'package:luxe_auto_app/presentation/widgets/gradient_button.dart';
import 'dart:ui';

class CarDetailsScreen extends ConsumerStatefulWidget {
  final CarModel car;

  const CarDetailsScreen({super.key, required this.car});

  @override
  ConsumerState<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends ConsumerState<CarDetailsScreen> {
  final PageController _pageController = PageController();


  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isFav = ref.watch(isFavoriteProvider(widget.car.id));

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

          CustomScrollView(
            slivers: [
              // ─── Image Gallery AppBar ─────────────────────────────
              SliverAppBar(
                expandedHeight: 350,
                pinned: true,
                backgroundColor: Colors.transparent,
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GlassContainer(
                    padding: EdgeInsets.zero,
                    borderRadius: 50,
                    child: IconButton(
                      icon: Icon(Iconsax.arrow_left, color: isDark ? Colors.white : Colors.black),
                      onPressed: () => context.pop(),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GlassContainer(
                      padding: EdgeInsets.zero,
                      borderRadius: 50,
                      child: IconButton(
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            isFav ? Iconsax.heart5 : Iconsax.heart,
                            key: ValueKey(isFav),
                            color: isFav ? AppColors.error : (isDark ? Colors.white : Colors.black),
                          ),
                        ),
                        onPressed: () {
                          ref.read(favoritesProvider.notifier).toggleFavorite(widget.car.id);
                        },
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    children: [
                      Hero(
                        tag: 'car_image_${widget.car.id}',
                        child: PageView.builder(
                          controller: _pageController,
                          onPageChanged: (index) {},
                          itemCount: widget.car.images.length,
                          itemBuilder: (context, index) {
                            return CachedNetworkImage(
                              imageUrl: widget.car.images[index],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            );
                          },
                        ),
                      ),
                      
                      // Gradient overlay at bottom of image
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 100,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                isDark ? AppColors.darkBg : AppColors.lightBg,
                              ],
                            ),
                          ),
                        ),
                      ),
                      
                      // Page Indicator
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: SmoothPageIndicator(
                            controller: _pageController,
                            count: widget.car.images.length,
                            effect: ExpandingDotsEffect(
                              activeDotColor: AppColors.accent,
                              dotColor: Colors.white.withValues(alpha: 0.5),
                              dotHeight: 6,
                              dotWidth: 6,
                              expansionFactor: 3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Content ────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Info
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.car.brand,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.textMuted,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.car.model,
                                  style: Theme.of(context).textTheme.displaySmall,
                                ),
                              ],
                            ).animate().slideX(begin: -0.2, end: 0, duration: 400.ms).fadeIn(),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                Formatters.currency(widget.car.price),
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: AppColors.accent,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Iconsax.star1, size: 16, color: AppColors.gold),
                                  const SizedBox(width: 4),
                                  Text(
                                    Formatters.rating(widget.car.rating),
                                    style: Theme.of(context).textTheme.titleSmall,
                                  ),
                                ],
                              ),
                            ],
                          ).animate().slideX(begin: 0.2, end: 0, duration: 400.ms).fadeIn(),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Specs Grid
                      Text(
                        AppStrings.specifications,
                        style: Theme.of(context).textTheme.titleLarge,
                      ).animate().fadeIn(delay: 200.ms),
                      
                      const SizedBox(height: 16),
                      
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 3,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 1.1,
                        children: [
                          _SpecCard(icon: Iconsax.calendar, title: 'Year', value: widget.car.year.toString()),
                          _SpecCard(icon: Iconsax.setting_2, title: 'Gear', value: widget.car.transmission),
                          _SpecCard(icon: Iconsax.gas_station, title: 'Fuel', value: widget.car.fuelType),
                          _SpecCard(icon: Iconsax.speedometer, title: 'Mileage', value: Formatters.mileage(widget.car.mileage)),
                          _SpecCard(icon: Iconsax.flash, title: 'Power', value: '${widget.car.horsepower} hp'),
                          _SpecCard(icon: Iconsax.user, title: 'Seats', value: widget.car.seats.toString()),
                        ].animate(interval: 50.ms).slideY(begin: 0.2, end: 0, delay: 300.ms).fadeIn(),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Description
                      Text(
                        AppStrings.description,
                        style: Theme.of(context).textTheme.titleLarge,
                      ).animate().fadeIn(delay: 600.ms),
                      
                      const SizedBox(height: 12),
                      
                      Text(
                        widget.car.description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.6,
                        ),
                      ).animate().fadeIn(delay: 700.ms),
                      
                      const SizedBox(height: 32),
                      
                      // Dealer Info
                      Text(
                        AppStrings.dealerInfo,
                        style: Theme.of(context).textTheme.titleLarge,
                      ).animate().fadeIn(delay: 800.ms),
                      
                      const SizedBox(height: 12),
                      
                      GlassContainer(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: AppColors.accent.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Iconsax.shop, color: AppColors.accent),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.car.dealerName,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(Iconsax.location, size: 14, color: AppColors.textMuted),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          widget.car.dealerLocation,
                                          style: Theme.of(context).textTheme.bodySmall,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Iconsax.call, color: AppColors.accent),
                              onPressed: () {},
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.accent.withValues(alpha: 0.1),
                              ),
                            ),
                          ],
                        ),
                      ).animate().slideY(begin: 0.2, end: 0, delay: 900.ms).fadeIn(),
                      
                      const SizedBox(height: 100), // Space for bottom button
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom Action Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(context).padding.bottom + 16),
                  decoration: BoxDecoration(
                    color: isDark 
                        ? AppColors.darkSurface.withValues(alpha: 0.8) 
                        : AppColors.lightSurface.withValues(alpha: 0.8),
                    border: Border(
                      top: BorderSide(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GradientButton(
                          text: AppStrings.bookTestDrive,
                          icon: Iconsax.calendar_tick,
                          onPressed: () {
                            // Navigate to booking
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().slideY(begin: 1.0, end: 0, duration: 500.ms, delay: 500.ms),
          ),
        ],
      ),
    );
  }
}

class _SpecCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _SpecCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: AppColors.accent),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: isDark ? AppColors.textWhite : AppColors.textDark,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
