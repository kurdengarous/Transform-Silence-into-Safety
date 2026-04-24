import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/earthquake.dart';
import '../../domain/repositories/earthquake_repository.dart';
import '../models/earthquake_model.dart';
import '../../core/utils/sensor_service.dart';
import '../datasources/database_service.dart';

class EarthquakeRepositoryImpl implements EarthquakeRepository {
  final SensorService sensorService;
  final DatabaseService databaseService;
  final String apiUrl = "https://api.orhanaydogdu.com.tr/deprem/kandilli/live"; // Reliable TR source

  EarthquakeRepositoryImpl({
    required this.sensorService,
    required this.databaseService,
  });

  @override
  Future<List<Earthquake>> getRecentEarthquakes() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['result'];
        return results.map((e) => EarthquakeModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      // Fallback to local DB if offline
      return await databaseService.getSavedEarthquakes();
    }
  }

  @override
  Stream<double> getAccelerometerStream() {
    return sensorService.tremorStream;
  }

  @override
  Future<void> triggerAlert() async {
    // Logic for combining sensor data and API data would go here
  }

  @override
  Future<void> saveEarthquake(Earthquake earthquake) async {
    if (earthquake is EarthquakeModel) {
      await databaseService.insertEarthquake(earthquake);
    }
  }
}
