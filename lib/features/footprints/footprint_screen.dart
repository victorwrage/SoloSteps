import 'package:flutter/material.dart';

class FootprintScreen extends StatelessWidget {
  const FootprintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2421),
      appBar: AppBar(
        title: const Text('影子朋友圈', style: TextStyle(color: Color(0xFFFFFFF0))),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return Card(
            color: const Color(0xFF2A3431),
            margin: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.grey[800],
                  child: const Center(child: Icon(Icons.image, color: Colors.white54, size: 50)),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '位置: 某处的角落',
                        style: TextStyle(color: Colors.green[200], fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '天气: 细雨，适合独处的午后',
                        style: TextStyle(color: Color(0xFFFFFFF0), fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
