import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/utils/notification_service.dart';
import 'core/utils/sensor_service.dart';
import 'core/utils/theme.dart';
import 'data/datasources/database_service.dart';
import 'data/repositories/earthquake_repository_impl.dart';
import 'presentation/providers/earthquake_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Core Services
  final notificationService = NotificationService();
  await notificationService.init();

  final sensorService = SensorService();
  sensorService.startMonitoring();

  final databaseService = DatabaseService();

  // Initialize Repository
  final repository = EarthquakeRepositoryImpl(
    sensorService: sensorService,
    databaseService: databaseService,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EarthquakeProvider(
            repository: repository,
            notificationService: notificationService,
          ),
        ),
      ],
      child: const SessizDepremApp(),
    ),
  );
}

class SessizDepremApp extends StatelessWidget {
  const SessizDepremApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SessizDeprem',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.highContrastDark,
      home: const HomeScreen(),
    );
  }
}
