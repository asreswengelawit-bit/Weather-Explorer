import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/favorites_provider.dart';
import '../widgets/city_tile.dart';
import 'weather_screen.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite cities')),
      body: favorites.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 60),
                  SizedBox(height: 12),
                  Text('No favorite cities yet'),
                  Text('Search for a city and tap the heart.'),
                ],
              ),
            )
          : ListView.separated(
              itemCount: favorites.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final city = favorites[index];

                return CityTile(
                  city: city,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => WeatherScreen(city: city),
                      ),
                    );
                  },
                  trailing: IconButton(
                    tooltip: 'Remove favorite',
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      ref
                          .read(favoritesProvider.notifier)
                          .removeFavorite(city.id);
                    },
                  ),
                );
              },
            ),
    );
  }
}
