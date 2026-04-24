import '../entities/earthquake.dart';

abstract class EarthquakeRepository {
  Future<List<Earthquake>> getRecentEarthquakes();
  Stream<double> getAccelerometerStream();
  Future<void> triggerAlert();
  Future<void> saveEarthquake(Earthquake earthquake);
}
