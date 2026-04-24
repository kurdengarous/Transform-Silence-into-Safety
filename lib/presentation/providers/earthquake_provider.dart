import 'package:flutter/material.dart';
import '../../domain/entities/earthquake.dart';
import '../../domain/repositories/earthquake_repository.dart';
import '../../core/utils/vibration_service.dart';
import '../../core/utils/notification_service.dart';

class EarthquakeProvider with ChangeNotifier {
  final EarthquakeRepository repository;
  final NotificationService notificationService;

  List<Earthquake> _earthquakes = [];
  bool _isAlertActive = false;
  double _lastSensorReading = 0.0;

  EarthquakeProvider({
    required this.repository,
    required this.notificationService,
  }) {
    _init();
  }

  List<Earthquake> get earthquakes => _earthquakes;
  bool get isAlertActive => _isAlertActive;
  double get lastSensorReading => _lastSensorReading;

  void _init() {
    fetchEarthquakes();
    _listenToSensors();
  }

  Future<void> fetchEarthquakes() async {
    _earthquakes = await repository.getRecentEarthquakes();
    notifyListeners();
    
    // Check if any recent high-risk earthquake occurred in the last 5 minutes
    final highRisk = _earthquakes.where((e) => e.isHighRisk && 
      DateTime.now().difference(e.time).inMinutes < 5).toList();
    
    if (highRisk.isNotEmpty) {
      activateAlert("DEPREM UYARISI", "${highRisk.first.location} - ${highRisk.first.magnitude}");
    }
  }

  void _listenToSensors() {
    repository.getAccelerometerStream().listen((reading) {
      _lastSensorReading = reading;
      if (reading > 15.0) { // Significant tremor threshold
        activateAlert("SARSINTI ALGILANDI", "Lütfen güvenli bir yere geçin!");
      }
      notifyListeners();
    });
  }

  void activateAlert(String title, String body) {
    if (!_isAlertActive) {
      _isAlertActive = true;
      VibrationService.triggerEarthquakeVibration();
      notificationService.showEmergencyAlert(title, body);
      notifyListeners();
    }
  }

  void dismissAlert() {
    _isAlertActive = false;
    VibrationService.stopVibration();
    notifyListeners();
  }
}
