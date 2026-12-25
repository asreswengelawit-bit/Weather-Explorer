class City {
  final int id;
  final String name;
  final String country;
  final String? region;
  final double latitude;
  final double longitude;

  const City({
    required this.id,
    required this.name,
    required this.country,
    this.region,
    required this.latitude,
    required this.longitude,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] as int,
      name: json['name'] as String,
      country: json['country'] as String? ?? 'Unknown',
      region: json['admin1'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
