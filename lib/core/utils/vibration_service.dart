import 'package:vibration/vibration.dart';

class VibrationService {
  static Future<void> triggerEarthquakeVibration() async {
    if (await Vibration.hasVibrator() ?? false) {
      // Custom pattern for earthquake: Long, short, long (Morse for K - 'Korku' or just distinct)
      // Duration in ms: [wait, vibrate, wait, vibrate, ...]
      Vibration.vibrate(
        pattern: [500, 1000, 500, 2000, 500, 1000],
        intensities: [0, 255, 0, 255, 0, 255],
        repeat: 0, // Repeat until cancelled
      );
    }
  }

  static void stopVibration() {
    Vibration.cancel();
  }
}
