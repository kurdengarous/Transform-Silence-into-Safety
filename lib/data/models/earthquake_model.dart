import '../../domain/entities/earthquake.dart';

class EarthquakeModel extends Earthquake {
  EarthquakeModel({
    required super.id,
    required super.location,
    required super.magnitude,
    required super.time,
    required super.latitude,
    required super.longitude,
    required super.depth,
  });

  factory EarthquakeModel.fromJson(Map<String, dynamic> json) {
    return EarthquakeModel(
      id: json['id'] ?? json['rms'] ?? DateTime.now().toString(),
      location: json['yer'] ?? json['location'] ?? 'Bilinmeyen Konum',
      magnitude: double.parse(json['mag'].toString()),
      time: DateTime.parse(json['date'] ?? json['time']),
      latitude: double.parse(json['lat'].toString()),
      longitude: double.parse(json['lng'].toString()),
      depth: double.parse(json['depth'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location': location,
      'magnitude': magnitude,
      'time': time.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'depth': depth,
    };
  }
}
