import 'package:flutter/material.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/features/home/home_screen.dart';
import 'package:solo_steps/core/utils/mocker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvManager.load();
  await StorageService.init();
  await Mocker.generateIfEmpty();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ivoryWhite = Color(0xFFFFFFF0);
    const darkBg = Color(0xFF1A2421);

    return MaterialApp(
      title: 'SoloSteps',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBg,
        primaryColor: darkBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: darkBg,
          primary: ivoryWhite,
          background: darkBg,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: ivoryWhite),
          bodyMedium: TextStyle(color: ivoryWhite),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: darkBg,
          foregroundColor: ivoryWhite,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
