import 'package:flutter/material.dart';
import 'package:solo_steps/features/map/map_screen.dart';
import 'package:solo_steps/features/ai_suggest/ai_suggest_screen.dart';
import 'package:solo_steps/features/footprint/shadow_moments_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const MapScreen(),
    const AISuggestScreen(),
    const Scaffold(
      backgroundColor: Color(0xFF1A2421),
      body: SafeArea(child: ShadowMomentsList()),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: const Color(0xFF1A2421),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white54,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: '地图'),
            BottomNavigationBarItem(
                icon: Icon(Icons.auto_awesome), label: 'AI建议'),
            BottomNavigationBarItem(
                icon: Icon(Icons.history_edu), label: '足迹'),
          ],
        ),
      ),
    );
  }
}
