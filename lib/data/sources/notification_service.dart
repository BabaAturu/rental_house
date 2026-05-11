import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';

/// Service class to handle Firebase Cloud Messaging (FCM) and local notifications.
class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  /// Initializes notification settings and requests permissions.
  Future<void> initialize() async {
    // 1. Request Permission (Required for iOS/Android 13+)
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted notification permission');
    }

    // 2. Initialize Local Notifications for Foreground (Skip on Web)
    if (!kIsWeb) {
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      
      const InitializationSettings initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
      );

      // 'settings' የሚለው ስም ያለው መለኪያ የግድ ያስፈልጋል
      await _localNotifications.initialize(settings: initializationSettings);
    }

    // 3. Handle Foreground Messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (!kIsWeb) {
        _showLocalNotification(message);
      } else {
        debugPrint('Foreground message received: ${message.notification?.title}');
      }
    });

    // 4. Handle Background/Terminated state opening
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notification opened app: ${message.data}');
    });
  }

  /// Gets the unique device token for sending targeted notifications.
  Future<String?> getToken() async {
    return await _fcm.getToken();
  }

  /// Displays a notification when the app is in the foreground.
  Future<void> _showLocalNotification(RemoteMessage message) async {
    if (kIsWeb) return; // Local notifications are handled differently on web

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'rental_house_channel', // channelId
      'Rental House Notifications', // channelName
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    // እዚህ ጋር id, title, body እና notificationDetails የሚሉትን ስሞች መጠቀም አለብን
    await _localNotifications.show(
      id: message.hashCode,
      title: message.notification?.title ?? 'New Notification',
      body: message.notification?.body ?? '',
      notificationDetails: platformChannelSpecifics,
    );
  }
}
