import 'dart:async';
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import '../../services/notification_service.dart';

class SafetyTimer extends StatefulWidget {
  const SafetyTimer({super.key});

  @override
  State<SafetyTimer> createState() => _SafetyTimerState();
}

class _SafetyTimerState extends State<SafetyTimer> {
  Timer? _timer;
  int _secondsRemaining = 0;
  bool _isRunning = false;
  final NotificationService _notificationService = NotificationService();

  void _startTimer(int minutes) {
    setState(() {
      _secondsRemaining = minutes * 60;
      _isRunning = true;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _triggerAlert();
      }
    });
  }

  void _triggerAlert() {
    _timer?.cancel();
    Timer.periodic(const Duration(seconds: 5), (timer) async {
      if (!_isRunning) {
        timer.cancel();
        return;
      }
      _notificationService.showNotification(
        id: 1,
        title: '安全确认',
        body: '倒计时已结束，请确认您的安全！',
      );
      if (await Vibration.hasVibrator()) {
        Vibration.vibrate(duration: 1000);
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _notificationService.cancelAll();
    setState(() {
      _isRunning = false;
      _secondsRemaining = 0;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A2421),
      appBar: AppBar(
        title: const Text('隐形安全计时器', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _formatTime(_secondsRemaining),
              style: const TextStyle(fontSize: 48, color: Color(0xFFFFFFF0)),
            ),
            const SizedBox(height: 40),
            if (!_isRunning)
              ElevatedButton(
                onPressed: () => _startTimer(120), // Default 2 hours
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green[800]),
                child: const Text('开启 2 小时安全守护'),
              )
            else
              ElevatedButton(
                onPressed: _stopTimer,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red[800]),
                child: const Text('我已平安'),
              ),
          ],
        ),
      ),
    );
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}
