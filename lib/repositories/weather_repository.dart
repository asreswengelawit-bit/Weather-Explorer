import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/city.dart';
import '../models/weather.dart';

class WeatherRepository {
  final http.Client client;

  WeatherRepository(this.client);

  Future<List<City>> searchCities(String query) async {
    if (query.trim().length < 2) {
      return [];
    }

    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': query.trim(),
      'count': '10',
      'language': 'en',
      'format': 'json',
    });

    final response = await client.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('City search failed');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;

    final results = json['results'] as List<dynamic>? ?? [];

    return results
        .map((item) => City.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Weather> getWeather(City city) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': city.latitude.toString(),
      'longitude': city.longitude.toString(),
      'current': 'temperature_2m,wind_speed_10m,weather_code',
      'daily': 'weather_code,temperature_2m_max,temperature_2m_min',
      'timezone': 'auto',
      'forecast_days': '7',
      'temperature_unit': 'celsius',
      'wind_speed_unit': 'kmh',
    });

    final response = await client.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Weather request failed');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;

    return Weather.fromJson(json);
  }
}
