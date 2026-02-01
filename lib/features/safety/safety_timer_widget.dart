import 'package:flutter/material.dart';
import 'dart:async';
import 'package:solo_steps/features/safety/safety_timer_service.dart';

class SafetyTimerWidget extends StatefulWidget {
  const SafetyTimerWidget({super.key});

  @override
  State<SafetyTimerWidget> createState() => _SafetyTimerWidgetState();
}

class _SafetyTimerWidgetState extends State<SafetyTimerWidget> {
  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isRunning = false;
  bool _isAlerting = false;

  void _startTimer(int minutes) {
    setState(() {
      _remainingSeconds = minutes * 60;
      _isRunning = true;
      _isAlerting = false;
    });
    SafetyTimerService.startTimer(minutes);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _timer?.cancel();
          _isRunning = false;
          _isAlerting = true;
          SafetyTimerService.startAlertLoop();
        }
      });
    });
  }

  void _confirmSafety() {
    _timer?.cancel();
    SafetyTimerService.cancelTimer();
    SafetyTimerService.stopAlertLoop();
    setState(() {
      _remainingSeconds = 0;
      _isRunning = false;
      _isAlerting = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _isAlerting ? Colors.red.withOpacity(0.3) : const Color(0xFF2A3431),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              _isAlerting ? '⚠️ 安全警告' : '安全计时器',
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 10),
            if (!_isAlerting)
              Text(
                '${(_remainingSeconds ~/ 60).toString().padLeft(2, '0')}:${(_remainingSeconds % 60).toString().padLeft(2, '0')}',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold),
              )
            else
              const Text(
                '请立即确认安全',
                style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
              ),
            const SizedBox(height: 10),
            if (!_isRunning && !_isAlerting)
              ElevatedButton(
                onPressed: () => _startTimer(120),
                child: const Text('开启 2 小时倒计时'),
              )
            else
              ElevatedButton(
                onPressed: _confirmSafety,
                style: ElevatedButton.styleFrom(
                    backgroundColor: _isAlerting ? Colors.red : Colors.green),
                child: Text(_isAlerting ? '我平安，停止报警' : '我已平安'),
              ),
          ],
        ),
      ),
    );
  }
}
