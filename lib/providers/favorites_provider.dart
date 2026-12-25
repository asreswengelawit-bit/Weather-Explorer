import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';

class FavoritesNotifier extends Notifier<List<City>> {
  @override
  List<City> build() => [];

  bool isFavorite(int cityId) {
    return state.any((city) => city.id == cityId);
  }

  void toggleFavorite(City city) {
    if (isFavorite(city.id)) {
      state = [
        for (final item in state)
          if (item.id != city.id) item,
      ];
    } else {
      state = [...state, city];
    }
  }

  void removeFavorite(int cityId) {
    state = state.where((city) => city.id != cityId).toList();
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, List<City>>(
  FavoritesNotifier.new,
);
