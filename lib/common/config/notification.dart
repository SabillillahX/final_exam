import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class LocalNotificationHandler {
  static Future<void> init() async {
    // Initialization code for local notifications
    await _askNotificationPermission();
    await _initAwesomeNotifications();
  }

  static Future<void> _askNotificationPermission() async {
    var status = await Permission.notification.status;
    
    if (status.isDenied) {
      await Permission.notification.request();
    }
  }

  static Future<void> _initAwesomeNotifications() async {
    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'Basic Notifications',
          channelDescription: 'Notification channel for basic tests',
        ),
      ],
    );
  }
}