import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/data/models/car_model.dart';
import 'package:luxe_auto_app/presentation/providers/car_providers.dart';

/// Favorites notifier — manages car wishlist.
class FavoritesNotifier extends StateNotifier<List<String>> {
  FavoritesNotifier() : super([]);

  void toggleFavorite(String carId) {
    if (state.contains(carId)) {
      state = state.where((id) => id != carId).toList();
    } else {
      state = [...state, carId];
    }
  }

  bool isFavorite(String carId) => state.contains(carId);
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<String>>(
  (ref) => FavoritesNotifier(),
);

/// Provider that resolves favorite IDs to full CarModel objects.
final favoritesCarsProvider = Provider<List<CarModel>>((ref) {
  final favoriteIds = ref.watch(favoritesProvider);
  final allCars = ref.watch(carListProvider);
  return allCars.where((car) => favoriteIds.contains(car.id)).toList();
});

/// Check if a specific car is favorited.
final isFavoriteProvider = Provider.family<bool, String>((ref, carId) {
  final favorites = ref.watch(favoritesProvider);
  return favorites.contains(carId);
});
