import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/core/constants/app_strings.dart';
import 'package:luxe_auto_app/presentation/providers/favorites_provider.dart';
import 'package:luxe_auto_app/presentation/widgets/car_card.dart';
import 'package:luxe_auto_app/presentation/widgets/common_widgets.dart';
import 'package:iconsax/iconsax.dart';
import 'package:go_router/go_router.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesCarsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.favorites),
      ),
      body: favorites.isEmpty
          ? const EmptyStateWidget(
              icon: Iconsax.heart,
              title: AppStrings.noFavorites,
              description: AppStrings.noFavoritesDesc,
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final car = favorites[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: CarCard(
                    car: car,
                    onTap: () {
                      context.pushNamed('car_details', extra: car.id);
                    },
                  ),
                );
              },
            ),
    );
  }
}
