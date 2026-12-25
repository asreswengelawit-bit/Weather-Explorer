import 'package:flutter/material.dart';

import '../models/city.dart';

class CityTile extends StatelessWidget {
  final City city;
  final VoidCallback onTap;
  final Widget? trailing;

  const CityTile({
    super.key,
    required this.city,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final subtitle = [
      if (city.region != null) city.region!,
      city.country,
    ].join(', ');

    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.location_city)),
      title: Text(city.name),
      subtitle: Text(subtitle),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
