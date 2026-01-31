import 'package:flutter/material.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> mockMoments = [
      {
        'location': '静谧茶屋 · 杭州',
        'weather': '微雨，适宜独处',
        'date': '2023-10-20',
      },
      {
        'location': '无名书店 · 上海',
        'weather': '多云，光影柔和',
        'date': '2023-10-21',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1A2421),
      appBar: AppBar(
        title: const Text('影子朋友圈', style: TextStyle(color: Color(0xFFFFFFF0))),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockMoments.length,
        itemBuilder: (context, index) {
          final moment = mockMoments[index];
          return Card(
            color: const Color(0xFF252F2C),
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2C3633),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  child: const Icon(Icons.photo_outlined,
                      size: 48, color: Colors.white10),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 16, color: Color(0xFFFFFFF0)),
                          const SizedBox(width: 4),
                          Text(
                            moment['location']!,
                            style: const TextStyle(
                                color: Color(0xFFFFFFF0), fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        moment['weather']!,
                        style: TextStyle(
                            color: const Color(0xFFFFFFF0).withOpacity(0.7),
                            fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        moment['date']!,
                        style: TextStyle(
                            color: const Color(0xFFFFFFF0).withOpacity(0.4),
                            fontSize: 10),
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
