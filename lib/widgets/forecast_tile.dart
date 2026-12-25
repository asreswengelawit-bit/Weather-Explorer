import 'package:flutter/material.dart';

import '../models/weather.dart';
import '../utils/weather_utils.dart';
import 'weather_icon.dart';

class ForecastTile extends StatelessWidget {
  final DailyForecast forecast;
  final bool fahrenheit;

  const ForecastTile({
    super.key,
    required this.forecast,
    required this.fahrenheit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: WeatherIcon(code: forecast.weatherCode, size: 32),
      title: Text(weekdayName(forecast.date)),
      subtitle: Text(weatherDescription(forecast.weatherCode)),
      trailing: Text(
        '${formatTemperature(forecast.maxTemperature, fahrenheit)} / '
        '${formatTemperature(forecast.minTemperature, fahrenheit)}',
      ),
    );
  }
}
