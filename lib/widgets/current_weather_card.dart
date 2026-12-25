import 'package:flutter/material.dart';

import '../models/weather.dart';
import '../utils/weather_utils.dart';
import 'weather_icon.dart';

class CurrentWeatherCard extends StatelessWidget {
  final Weather weather;
  final bool fahrenheit;

  const CurrentWeatherCard({
    super.key,
    required this.weather,
    required this.fahrenheit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            WeatherIcon(code: weather.weatherCode, size: 80),
            const SizedBox(height: 12),
            Text(
              formatTemperature(weather.temperature, fahrenheit),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            Text(
              weatherDescription(weather.weatherCode),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.air),
                const SizedBox(width: 8),
                Text('Wind: ${weather.windSpeed.round()} km/h'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
