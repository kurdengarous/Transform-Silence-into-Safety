namespace sessiz_deprem;

class Earthquake {
  final String id;
  final String location;
  final double magnitude;
  final DateTime time;
  final double latitude;
  final double longitude;
  final double depth;

  Earthquake({
    required this.id,
    required this.location,
    required this.magnitude,
    required this.time,
    required this.latitude,
    required this.longitude,
    required this.depth,
  });

  bool get isHighRisk => magnitude >= 4.0;
}
