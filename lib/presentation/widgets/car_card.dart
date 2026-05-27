import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:luxe_auto_app/core/constants/app_colors.dart';
import 'package:luxe_auto_app/core/utils/formatters.dart';
import 'package:luxe_auto_app/data/models/car_model.dart';
import 'package:luxe_auto_app/presentation/providers/favorites_provider.dart';
import 'package:shimmer/shimmer.dart';

/// Premium car card widget with image, brand, price, rating, and specs.
class CarCard extends ConsumerStatefulWidget {
  final CarModel car;
  final VoidCallback onTap;
  final bool isCompact;

  const CarCard({
    super.key,
    required this.car,
    required this.onTap,
    this.isCompact = false,
  });

  @override
  ConsumerState<CarCard> createState() => _CarCardState();
}

class _CarCardState extends ConsumerState<CarCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 120),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isFav = ref.watch(isFavoriteProvider(widget.car.id));

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.isCompact ? 220 : null,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              width: 1,
            ),
            boxShadow: isDark
                ? []
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Image Section ───────────────────────────
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Hero(
                      tag: 'car_image_${widget.car.id}',
                      child: CachedNetworkImage(
                        imageUrl: widget.car.images.first,
                        height: widget.isCompact ? 140 : 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: isDark
                              ? AppColors.darkCardLight
                              : Colors.grey[300]!,
                          highlightColor: isDark
                              ? AppColors.darkCard
                              : Colors.grey[100]!,
                          child: Container(
                            height: widget.isCompact ? 140 : 180,
                            color: Colors.white,
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          height: widget.isCompact ? 140 : 180,
                          color: isDark
                              ? AppColors.darkCardLight
                              : Colors.grey[200],
                          child: Icon(
                            Iconsax.car,
                            size: 48,
                            color: isDark
                                ? AppColors.textMuted
                                : AppColors.textDarkMuted,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Status badge
                  Positioned(
                    top: 12,
                    left: 12,
                    child: _StatusBadge(status: widget.car.status),
                  ),

                  // Favorite button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        ref
                            .read(favoritesProvider.notifier)
                            .toggleFavorite(widget.car.id);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.black.withValues(alpha: 0.5)
                              : Colors.white.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, animation) {
                            return ScaleTransition(
                              scale: animation,
                              child: child,
                            );
                          },
                          child: Icon(
                            isFav ? Iconsax.heart5 : Iconsax.heart,
                            key: ValueKey(isFav),
                            size: 20,
                            color: isFav ? AppColors.error : AppColors.textMuted,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // ─── Info Section ────────────────────────────
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand & Model
                    Text(
                      '${widget.car.brand} ${widget.car.model}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: widget.isCompact ? 14 : 16,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),

                    // Year & Rating
                    Row(
                      children: [
                        Text(
                          '${widget.car.year}',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: isDark
                                        ? AppColors.textMuted
                                        : AppColors.textDarkMuted,
                                  ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Iconsax.star1,
                            size: 14, color: AppColors.gold),
                        const SizedBox(width: 3),
                        Text(
                          Formatters.rating(widget.car.rating),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppColors.textLight
                                    : AppColors.textDark,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Spec chips
                    if (!widget.isCompact)
                      Row(
                        children: [
                          _SpecChip(
                            icon: Iconsax.gas_station,
                            label: widget.car.fuelType,
                            isDark: isDark,
                          ),
                          const SizedBox(width: 6),
                          _SpecChip(
                            icon: Iconsax.setting_2,
                            label: widget.car.transmission,
                            isDark: isDark,
                          ),
                        ],
                      ),
                    if (!widget.isCompact) const SizedBox(height: 12),

                    // Price
                    Text(
                      Formatters.currency(widget.car.price),
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: AppColors.accent,
                                fontWeight: FontWeight.w800,
                                fontSize: widget.isCompact ? 16 : 20,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small spec chip widget.
class _SpecChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDark;

  const _SpecChip({
    required this.icon,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCardLight
            : AppColors.lightCardHover,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 12,
            color: isDark ? AppColors.textMuted : AppColors.textDarkMuted,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isDark ? AppColors.textMuted : AppColors.textDarkMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Status badge (Available, Sold, Reserved).
class _StatusBadge extends StatelessWidget {
  final String status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor = Colors.white;

    switch (status.toLowerCase()) {
      case 'available':
        bgColor = AppColors.success;
        break;
      case 'sold':
        bgColor = AppColors.error;
        break;
      case 'reserved':
        bgColor = AppColors.warning;
        textColor = Colors.black87;
        break;
      default:
        bgColor = AppColors.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status[0].toUpperCase() + status.substring(1),
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

/// Shimmer loading placeholder for car cards.
class CarCardShimmer extends StatelessWidget {
  final bool isCompact;

  const CarCardShimmer({super.key, this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? AppColors.darkCardLight : Colors.grey[300]!,
      highlightColor: isDark ? AppColors.darkCard : Colors.grey[100]!,
      child: Container(
        width: isCompact ? 220 : null,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: isCompact ? 140 : 180,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 150,
                    height: 16,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 80,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  if (!isCompact) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: 100,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
