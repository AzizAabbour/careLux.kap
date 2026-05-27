import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/data/models/car_model.dart';
import 'package:luxe_auto_app/presentation/providers/car_providers.dart';

/// Search state.
class SearchState {
  final String query;
  final String? brand;
  final String? fuelType;
  final String? transmission;
  final double minPrice;
  final double maxPrice;
  final int? minYear;
  final int? maxYear;
  final bool isFiltering;

  const SearchState({
    this.query = '',
    this.brand,
    this.fuelType,
    this.transmission,
    this.minPrice = 0,
    this.maxPrice = 500000,
    this.minYear,
    this.maxYear,
    this.isFiltering = false,
  });

  SearchState copyWith({
    String? query,
    String? brand,
    String? fuelType,
    String? transmission,
    double? minPrice,
    double? maxPrice,
    int? minYear,
    int? maxYear,
    bool? isFiltering,
  }) {
    return SearchState(
      query: query ?? this.query,
      brand: brand ?? this.brand,
      fuelType: fuelType ?? this.fuelType,
      transmission: transmission ?? this.transmission,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      minYear: minYear ?? this.minYear,
      maxYear: maxYear ?? this.maxYear,
      isFiltering: isFiltering ?? this.isFiltering,
    );
  }

  SearchState clearFilters() {
    return SearchState(query: query);
  }
}

/// Search notifier.
class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier() : super(const SearchState());

  void updateQuery(String query) {
    state = state.copyWith(query: query);
  }

  void updateBrand(String? brand) {
    state = state.copyWith(brand: brand);
  }

  void updateFuelType(String? fuelType) {
    state = state.copyWith(fuelType: fuelType);
  }

  void updateTransmission(String? transmission) {
    state = state.copyWith(transmission: transmission);
  }

  void updatePriceRange(double min, double max) {
    state = state.copyWith(minPrice: min, maxPrice: max);
  }

  void updateYearRange(int? min, int? max) {
    state = state.copyWith(minYear: min, maxYear: max);
  }

  void toggleFiltering() {
    state = state.copyWith(isFiltering: !state.isFiltering);
  }

  void clearFilters() {
    state = state.clearFilters();
  }

  void clearAll() {
    state = const SearchState();
  }
}

final searchProvider =
    StateNotifierProvider<SearchNotifier, SearchState>(
  (ref) => SearchNotifier(),
);

/// Filtered search results.
final searchResultsProvider = Provider<List<CarModel>>((ref) {
  final search = ref.watch(searchProvider);
  final allCars = ref.watch(carListProvider);

  return allCars.where((car) {
    // Text query
    if (search.query.isNotEmpty) {
      final q = search.query.toLowerCase();
      final matchesText = car.brand.toLowerCase().contains(q) ||
          car.model.toLowerCase().contains(q) ||
          car.category.toLowerCase().contains(q) ||
          car.color.toLowerCase().contains(q);
      if (!matchesText) return false;
    }

    // Brand filter
    if (search.brand != null && car.brand != search.brand) return false;

    // Fuel type filter
    if (search.fuelType != null && car.fuelType != search.fuelType) {
      return false;
    }

    // Transmission filter
    if (search.transmission != null &&
        car.transmission != search.transmission) {
      return false;
    }

    // Price range
    if (car.price < search.minPrice || car.price > search.maxPrice) {
      return false;
    }

    // Year range
    if (search.minYear != null && car.year < search.minYear!) return false;
    if (search.maxYear != null && car.year > search.maxYear!) return false;

    return true;
  }).toList();
});

/// Search suggestions based on current query.
final searchSuggestionsProvider = Provider<List<String>>((ref) {
  final query = ref.watch(searchProvider).query.toLowerCase();
  if (query.isEmpty) return [];

  final cars = ref.watch(carListProvider);
  final suggestions = <String>{};

  for (final car in cars) {
    if (car.brand.toLowerCase().contains(query)) {
      suggestions.add(car.brand);
    }
    if (car.model.toLowerCase().contains(query)) {
      suggestions.add('${car.brand} ${car.model}');
    }
    if (car.category.toLowerCase().contains(query)) {
      suggestions.add(car.category);
    }
  }

  return suggestions.take(5).toList();
});
