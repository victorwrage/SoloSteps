import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:vibration/vibration.dart';

class SafetyTimerService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static Timer? _alertTimer;

  static Future<void> init() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = IOSInitializationSettings();
    const initSettings =
        InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _notificationsPlugin.initialize(initSettings);
    tz.initializeTimeZones();
  }

  static Future<void> startTimer(int minutes) async {
    final scheduledDate =
        tz.TZDateTime.now(tz.local).add(Duration(minutes: minutes));

    const androidDetails = AndroidNotificationDetails(
      'safety_timer',
      'Safety Timer',
      channelDescription: 'Alerts when safety timer expires',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      enableVibration: true,
    );
    const iosDetails = IOSNotificationDetails();
    const details =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _notificationsPlugin.zonedSchedule(
      0,
      '安全提醒',
      '倒计时结束，请确认您的安全状态',
      scheduledDate,
      details,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  static Future<void> cancelTimer() async {
    await _notificationsPlugin.cancel(0);
    stopAlertLoop();
  }

  static Future<void> startAlertLoop() async {
    _alertTimer?.cancel();
    _alertTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      const androidDetails = AndroidNotificationDetails(
        'safety_alert',
        'Safety Alert',
        importance: Importance.max,
        priority: Priority.high,
        enableVibration: true,
      );
      const details =
          NotificationDetails(android: androidDetails, iOS: IOSNotificationDetails());
      await _notificationsPlugin.show(
          1, '安全警戒', '您还未确认安全，请尽快处理！', details);

      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(duration: 2000);
      }
    });
  }

  static void stopAlertLoop() {
    _alertTimer?.cancel();
    _alertTimer = null;
    _notificationsPlugin.cancel(1);
  }
}
