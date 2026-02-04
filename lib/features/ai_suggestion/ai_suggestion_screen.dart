import 'package:flutter/material.dart';
import '../../services/ai_service.dart';
import '../../services/storage_service.dart';
import '../../models/plan.dart';

class AISuggestionScreen extends StatefulWidget {
  const AISuggestionScreen({super.key});

  @override
  State<AISuggestionScreen> createState() => _AISuggestionScreenState();
}

class _AISuggestionScreenState extends State<AISuggestionScreen> {
  final AIService _aiService = AIService();
  final StorageService _storageService = StorageService();
  List<Plan> _plans = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    final plans = await _storageService.getAllPlans();
    setState(() {
      _plans = plans;
    });
  }

  Future<void> _generatePlan() async {
    setState(() => _isLoading = true);
    try {
      final spots = await _storageService.getAllSpots();
      await _aiService.generateTripPlan('当前城市', spots);
      await _loadPlans();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2421),
      appBar: AppBar(
        title: const Text('AI 建议', style: TextStyle(color: Color(0xFFFFFFF0))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: _isLoading ? const CircularProgressIndicator() : const Icon(Icons.refresh, color: Colors.white),
            onPressed: _isLoading ? null : _generatePlan,
          ),
        ],
      ),
      body: _plans.isEmpty
          ? const Center(child: Text('暂无建议，点击右上角生成', style: TextStyle(color: Colors.white54)))
          : ListView.builder(
              itemCount: _plans.length,
              itemBuilder: (context, index) {
                final plan = _plans[index];
                return Card(
                  color: const Color(0xFF2A3431),
                  margin: const EdgeInsets.all(12),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plan.date.toString().substring(0, 16),
                          style: TextStyle(color: Colors.green[200], fontSize: 12),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          plan.aiContent,
                          style: const TextStyle(color: Color(0xFFFFFFF0), fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
