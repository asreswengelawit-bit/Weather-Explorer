import 'package:flutter/material.dart';

import '../utils/weather_utils.dart';

class WeatherIcon extends StatelessWidget {
  final int code;
  final double size;

  const WeatherIcon({super.key, required this.code, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Icon(
      weatherIcon(code),
      size: size,
      color: code == 0 ? Colors.amber : Colors.blueGrey,
    );
  }
}
