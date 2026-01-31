import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class SafetyTimer extends StatefulWidget {
  const SafetyTimer({super.key});

  @override
  State<SafetyTimer> createState() => _SafetyTimerState();
}

class _SafetyTimerState extends State<SafetyTimer> {
  Timer? _timer;
  Timer? _vibrationTimer;
  int _secondsRemaining = 0;
  bool _isRunning = false;
  bool _isVibrating = false;
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _initNotifications();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _initNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = IOSInitializationSettings();
    const initSettings =
        InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _notificationsPlugin.initialize(initSettings);
  }

  void _startTimer(int minutes) {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = minutes * 60;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _onTimerFinished();
        timer.cancel();
      }
    });
  }

  void _onTimerFinished() async {
    setState(() {
      _isRunning = false;
      _isVibrating = true;
    });

    const androidDetails = AndroidNotificationDetails(
      'safety_channel',
      'Safety Alerts',
      channelDescription: 'Channel for safety timer alerts',
      importance: Importance.max,
      priority: Priority.high,
    );
    const iosDetails = IOSNotificationDetails();
    const platformDetails =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _notificationsPlugin.show(
      0,
      '安全提醒',
      '预计归期已到，请确认是否平安。',
      platformDetails,
    );

    // Vibration loop
    _vibrationTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!_isVibrating) {
        timer.cancel();
      } else {
        HapticFeedback.vibrate();
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _vibrationTimer?.cancel();
    setState(() {
      _isRunning = false;
      _isVibrating = false;
      _secondsRemaining = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('安全计时器')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${(_secondsRemaining / 60).floor()}:${(_secondsRemaining % 60).toString().padLeft(2, '0')}',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            if (!_isRunning) ...[
              ElevatedButton(
                onPressed: () => _startTimer(1),
                child: const Text('开启 1 分钟倒计时 (测试)'),
              ),
              ElevatedButton(
                onPressed: () => _startTimer(60),
                child: const Text('开启 1 小时倒计时'),
              ),
              ElevatedButton(
                onPressed: () => _startTimer(120),
                child: const Text('开启 2 小时倒计时'),
              ),
            ] else
              ElevatedButton(
                onPressed: _stopTimer,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('我平安归来 (取消计时)'),
              ),
          ],
        ),
      ),
    );
  }
}
