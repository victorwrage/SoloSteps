import 'package:flutter/material.dart';
import 'package:solo_steps/services/ai_service.dart';
import 'package:solo_steps/services/storage_service.dart';
import 'package:solo_steps/models/plan.dart';
import 'package:solo_steps/features/safety/safety_timer_widget.dart';

class AISuggestScreen extends StatefulWidget {
  const AISuggestScreen({super.key});

  @override
  State<AISuggestScreen> createState() => _AISuggestScreenState();
}

class _AISuggestScreenState extends State<AISuggestScreen> {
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
      await _aiService.generateTripPlan(
          '当前城市', spots.map((e) => e.name).toList());
      _loadPlans();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('生成失败: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2421),
      appBar: AppBar(
        title: const Text('AI 行程建议', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SafetyTimerWidget(),
          Expanded(
            child: _plans.isEmpty
                ? const Center(
                    child: Text('暂无建议，点击下方按钮生成',
                        style: TextStyle(color: Colors.white54)))
                : ListView.builder(
                    itemCount: _plans.length,
                    itemBuilder: (context, index) => Card(
                      color: const Color(0xFF2A3431),
                      margin: const EdgeInsets.all(8),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          _plans[index].aiContent,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _generatePlan,
                    child: const Text('生成下午避人路线'),
                  ),
          ),
        ],
      ),
    );
  }
}
