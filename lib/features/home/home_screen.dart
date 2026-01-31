import 'package:flutter/material.dart';
import 'package:solo_steps/features/map/map_screen.dart';
import 'package:solo_steps/features/feed/feed_screen.dart';
import 'package:solo_steps/features/safety/safety_timer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MapScreen(),
    const SafetyTimer(), // Placeholder for AI suggestions or Safety
    const FeedScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    const ivoryWhite = Color(0xFFFFFFF0);
    const darkBg = Color(0xFF1A2421);

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: darkBg,
        selectedItemColor: ivoryWhite,
        unselectedItemColor: ivoryWhite.withOpacity(0.5),
        showSelectedLabels: true,
        showUnselectedLabels: false,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: '地图',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timer_outlined),
            activeIcon: Icon(Icons.timer),
            label: '安全',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome_outlined),
            activeIcon: Icon(Icons.auto_awesome),
            label: '足迹',
          ),
        ],
      ),
    );
  }
}
