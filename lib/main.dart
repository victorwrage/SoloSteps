import 'package:flutter/material.dart';
import 'package:solo_steps/core/config/env_manager.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/services/notification_service.dart';
import 'package:solo_steps/core/utils/mocker.dart';
import 'package:solo_steps/features/map/map_screen.dart';
import 'package:solo_steps/features/ai_suggestion/ai_suggestion_screen.dart';
import 'package:solo_steps/features/footprints/footprint_screen.dart';
import 'package:solo_steps/features/safety/safety_timer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvManager.load();
  await StorageService().init();
  await NotificationService().init();
  await Mocker.generateInitialDataIfEmpty();
  runApp(const SoloStepsApp());
}

class SoloStepsApp extends StatelessWidget {
  const SoloStepsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SoloSteps',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF1A2421),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A2421),
          primary: const Color(0xFF1A2421),
          secondary: const Color(0xFF2E7D32),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFFFFFFF0)),
          bodyMedium: TextStyle(color: Color(0xFFFFFFF0)),
        ),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const MapScreen(),
    const AISuggestionScreen(),
    const FootprintScreen(),
    const SafetyTimer(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: const Color(0xFF1A2421),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          backgroundColor: const Color(0xFF1A2421),
          selectedItemColor: Colors.green[200],
          unselectedItemColor: Colors.white54,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: '地图'),
            BottomNavigationBarItem(icon: Icon(Icons.auto_awesome_outlined), label: 'AI 建议'),
            BottomNavigationBarItem(icon: Icon(Icons.history_outlined), label: '足迹'),
            BottomNavigationBarItem(icon: Icon(Icons.security_outlined), label: '安全'),
          ],
        ),
      ),
    );
  }
}
