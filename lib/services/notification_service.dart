import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
  }

  static Future<void> show(String text) async {
    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      "LifeOps Reminder",
      text,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'lifeops',
          'LifeOps',
          importance: Importance.max,
        ),
      ),
    );
  }
}
