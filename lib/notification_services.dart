import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationServices {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  //Call this from HomeScreen initState
  Future<void> init() async {
    // Request permission
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print("Permission status: ${settings.authorizationStatus}");

    // Get FCM token
    String? token = await _messaging.getToken();
    print("FCM Token: $token");

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      String? title = message.notification?.title ?? message.data['title'];
      String? body = message.notification?.body ?? message.data['body'];
      print("Foreground message received: $title");
      await saveMessageToFirestore(title, body);
    });

    // Tap on notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      String? title = message.notification?.title ?? message.data['title'];
      String? body = message.notification?.body ?? message.data['body'];
      print("Notification tapped: $title");
      await saveMessageToFirestore(title, body);
    });

    //  terminated state
    RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      String? title =
          initialMessage.notification?.title ?? initialMessage.data['title'];
      String? body =
          initialMessage.notification?.body ?? initialMessage.data['body'];
      print("App opened from terminated state: $title");
      await saveMessageToFirestore(title, body);
    }

  }

  // Save notification to Firestore
  Future<void> saveMessageToFirestore(String? title, String? body) async {
    await FirebaseFirestore.instance.collection('notifications').add({
      'title': title ?? "",
      'body': body ?? "",
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> saveMessageToFirestoreStatic(
      String? title, String? body) async {
    await FirebaseFirestore.instance.collection('notifications').add({
      'title': title ?? "",
      'body': body ?? "",
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}