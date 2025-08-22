import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FCMService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// طلب صلاحيات الإشعارات
  Future<void> requestPermission() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  /// الحصول على FCM Token الخاص بالجهاز
  Future<String?> getToken() async {
    return await _messaging.getToken();
  }

  /// تحديث FCM Token في قاعدة البيانات (يتم استخدام FirestoreService)
  Future<void> updateToken(String uid, String token) async {
    // مثال: FirestoreService().updateUser(uid, {"fcmToken": token});
  }

  /// الاستماع للإشعارات أثناء تشغيل التطبيق (Foreground)
  void listenForegroundMessages(void Function(RemoteMessage) onMessage) {
    FirebaseMessaging.onMessage.listen(onMessage);
  }

  /// التعامل مع إشعارات الخلفية عند فتح التطبيق من خلال إشعار
  void listenBackgroundOpenedMessages(void Function(RemoteMessage) onMessageOpenedApp) {
    FirebaseMessaging.onMessageOpenedApp.listen(onMessageOpenedApp);
  }

  /// إرسال إشعار إلى جهاز معين باستخدام FCM HTTP API
  Future<void> sendPushNotification({
    required String fcmToken,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    try {
      const String serverKey = "YOUR_SERVER_KEY_HERE"; // ضع Server Key الخاص بـ Firebase Cloud Messaging
      final Uri postUrl = Uri.parse("https://fcm.googleapis.com/fcm/send");

      final Map<String, dynamic> payload = {
        "to": fcmToken,
        "notification": {
          "title": title,
          "body": body,
        },
        "data": data ?? {},
      };

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "key=$serverKey",
      };

      final response = await http.post(postUrl, headers: headers, body: jsonEncode(payload));
      if (response.statusCode != 200) {
        throw Exception("Error sending FCM message: ${response.body}");
      }
    } catch (e) {
      throw Exception("FCM send error: $e");
    }
  }
}
