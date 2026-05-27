import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/data/models/car_model.dart';
import 'package:luxe_auto_app/data/datasources/demo_data_source.dart';

/// Car list state notifier — manages the full car catalog.
class CarListNotifier extends StateNotifier<List<CarModel>> {
  CarListNotifier() : super([]) {
    loadCars();
  }

  Future<void> loadCars() async {
    // Simulate network delay for shimmer loading effect
    await Future.delayed(const Duration(milliseconds: 600));
    state = DemoDataSource.getCars();
  }

  void addCar(CarModel car) {
    state = [car, ...state];
  }

  void updateCar(CarModel updated) {
    state = state.map((c) => c.id == updated.id ? updated : c).toList();
  }

  void deleteCar(String carId) {
    state = state.where((c) => c.id != carId).toList();
  }

  void updateStatus(String carId, String status) {
    state = state.map((c) {
      if (c.id == carId) return c.copyWith(status: status);
      return c;
    }).toList();
  }
}

final carListProvider =
    StateNotifierProvider<CarListNotifier, List<CarModel>>(
  (ref) => CarListNotifier(),
);

/// Featured cars
final featuredCarsProvider = Provider<List<CarModel>>((ref) {
  final cars = ref.watch(carListProvider);
  return cars.where((c) => c.isFeatured).toList();
});

/// Recently added cars (last 5)
final recentCarsProvider = Provider<List<CarModel>>((ref) {
  final cars = ref.watch(carListProvider);
  final sorted = [...cars]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  return sorted.take(5).toList();
});

/// Popular brands (unique brands from catalog)
final popularBrandsProvider = Provider<List<String>>((ref) {
  final cars = ref.watch(carListProvider);
  return cars.map((c) => c.brand).toSet().toList();
});

/// Cars filtered by category
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

final filteredByCategoryProvider = Provider<List<CarModel>>((ref) {
  final cars = ref.watch(carListProvider);
  final category = ref.watch(selectedCategoryProvider);
  if (category == 'All') return cars;
  return cars.where((c) => c.category == category).toList();
});

/// Cars filtered by brand
final carsByBrandProvider =
    Provider.family<List<CarModel>, String>((ref, brand) {
  final cars = ref.watch(carListProvider);
  return cars.where((c) => c.brand == brand).toList();
});

/// Single car by ID
final carByIdProvider =
    Provider.family<CarModel?, String>((ref, carId) {
  final cars = ref.watch(carListProvider);
  try {
    return cars.firstWhere((c) => c.id == carId);
  } catch (_) {
    return null;
  }
});

/// Loading state
final carsLoadingProvider = StateProvider<bool>((ref) => true);
