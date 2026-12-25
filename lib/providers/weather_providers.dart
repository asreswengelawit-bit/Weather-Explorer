import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../models/city.dart';
import '../models/weather.dart';
import '../repositories/weather_repository.dart';

final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();

  ref.onDispose(client.close);

  return client;
});

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepository(ref.watch(httpClientProvider));
});

final citySearchProvider = FutureProvider.autoDispose
    .family<List<City>, String>((ref, query) async {
      final repository = ref.watch(weatherRepositoryProvider);

      return repository.searchCities(query);
    });

final weatherProvider = FutureProvider.autoDispose.family<Weather, City>((
  ref,
  city,
) async {
  final repository = ref.watch(weatherRepositoryProvider);

  return repository.getWeather(city);
});
