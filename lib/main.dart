import 'package:flutter/material.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/features/safety/safety_timer_service.dart';
import 'package:solo_steps/features/home/home_screen.dart';
import 'package:solo_steps/core/utils/mocker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvManager.load();
  await StorageService.init();
  await SafetyTimerService.init();
  await Mocker.seedIfEmpty();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SoloSteps',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1A2421),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A2421),
          brightness: Brightness.dark,
          primary: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
