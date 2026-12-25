import 'package:flutter/material.dart';

String formatTemperature(double celsius, bool fahrenheit) {
  final value = fahrenheit ? (celsius * 9 / 5) + 32 : celsius;

  final unit = fahrenheit ? 'F' : 'C';

  return '${value.round()}°$unit';
}

String weatherDescription(int code) {
  if (code == 0) return 'Clear sky';
  if (code == 1) return 'Mostly clear';
  if (code == 2) return 'Partly cloudy';
  if (code == 3) return 'Overcast';
  if (code == 45 || code == 48) return 'Fog';
  if (code >= 51 && code <= 57) return 'Drizzle';
  if (code >= 61 && code <= 67) return 'Rain';
  if (code >= 71 && code <= 77) return 'Snow';
  if (code >= 80 && code <= 82) return 'Rain showers';
  if (code == 85 || code == 86) return 'Snow showers';
  if (code >= 95 && code <= 99) return 'Thunderstorm';

  return 'Unknown';
}

IconData weatherIcon(int code) {
  if (code == 0) return Icons.wb_sunny;
  if (code == 1 || code == 2) {
    return Icons.wb_cloudy_outlined;
  }
  if (code == 3) return Icons.cloud;
  if (code == 45 || code == 48) return Icons.blur_on;
  if (code >= 51 && code <= 67) return Icons.grain;
  if (code >= 71 && code <= 77) return Icons.ac_unit;
  if (code >= 80 && code <= 82) return Icons.grain;
  if (code == 85 || code == 86) return Icons.ac_unit;
  if (code >= 95 && code <= 99) return Icons.thunderstorm;

  return Icons.cloud_outlined;
}

String weekdayName(DateTime date) {
  const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  return days[date.weekday - 1];
}
