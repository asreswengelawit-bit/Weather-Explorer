class DailyForecast {
  final DateTime date;
  final double maxTemperature;
  final double minTemperature;
  final int weatherCode;

  const DailyForecast({
    required this.date,
    required this.maxTemperature,
    required this.minTemperature,
    required this.weatherCode,
  });
}

class Weather {
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final List<DailyForecast> daily;

  const Weather({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.daily,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;

    final dates = daily['time'] as List<dynamic>;
    final maxTemps = daily['temperature_2m_max'] as List<dynamic>;
    final minTemps = daily['temperature_2m_min'] as List<dynamic>;
    final codes = daily['weather_code'] as List<dynamic>;

    final forecasts = List.generate(dates.length, (index) {
      return DailyForecast(
        date: DateTime.parse(dates[index] as String),
        maxTemperature: (maxTemps[index] as num).toDouble(),
        minTemperature: (minTemps[index] as num).toDouble(),
        weatherCode: (codes[index] as num).toInt(),
      );
    });

    return Weather(
      temperature: (current['temperature_2m'] as num).toDouble(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      weatherCode: (current['weather_code'] as num).toInt(),
      daily: forecasts,
    );
  }
}
