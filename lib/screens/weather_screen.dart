import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/weather_providers.dart';
import '../providers/favorites_provider.dart';
import '../providers/unit_provider.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/forecast_tile.dart';
import '../widgets/error_view.dart';

class WeatherScreen extends ConsumerWidget {
  final City city;

  const WeatherScreen({super.key, required this.city});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider(city));
    final favorites = ref.watch(favoritesProvider);
    final fahrenheit = ref.watch(fahrenheitProvider);

    final isFavorite = favorites.any((item) => item.id == city.id);

    Future<void> refresh() async {
      await ref.refresh(weatherProvider(city).future);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(city.name),
        actions: [
          IconButton(
            tooltip: 'Toggle favorite',
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
            onPressed: () {
              ref.read(favoritesProvider.notifier).toggleFavorite(city);
            },
          ),
        ],
      ),
      body: weather.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => ErrorView(
          message: 'Could not load weather. Check your connection.',
          onRetry: () {
            ref.invalidate(weatherProvider(city));
          },
        ),
        data: (data) => RefreshIndicator(
          onRefresh: refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                city.country,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('°C')),
                  ButtonSegment(value: true, label: Text('°F')),
                ],
                selected: {fahrenheit},
                onSelectionChanged: (values) {
                  ref
                      .read(fahrenheitProvider.notifier)
                      .setFahrenheit(values.first);
                },
              ),
              const SizedBox(height: 16),
              CurrentWeatherCard(weather: data, fahrenheit: fahrenheit),
              const SizedBox(height: 24),
              Text(
                '7-day forecast',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              ...data.daily.map(
                (day) => ForecastTile(forecast: day, fahrenheit: fahrenheit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
