import 'dart:async';
import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';

class SensorService {
  final _threshold = 12.0; // Gravity is ~9.8. Anything over 12 might indicate tremor.
  StreamSubscription<AccelerometerEvent>? _subscription;
  final _controller = StreamController<double>.broadcast();

  Stream<double> get tremorStream => _controller.stream;

  void startMonitoring() {
    _subscription = accelerometerEvents.listen((event) {
      // Calculate magnitude of acceleration
      double magnitude = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
      
      if (magnitude > _threshold) {
        _controller.add(magnitude);
      }
    });
  }

  void stopMonitoring() {
    _subscription?.cancel();
  }
}
