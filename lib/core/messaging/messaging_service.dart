import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../demo/demo_store.dart';

/// FCM (Firebase Cloud Messaging) bildirim servisi.
/// iOS ve Android 13+ için izin ister, token alır ve
/// ön plan / arka plan mesajlarını dinler.
///
/// Ayrıca `sendNotification()` metodu, yeni istek / durum değişikliği
/// gibi olaylarda hem DemoStore'a kaydeder hem de yerel bildirim gösterir
/// (arka uç sunucusu olmadığı için push simülasyonu).
class MessagingService {
  MessagingService._internal();
  static final MessagingService instance = MessagingService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin? _localNotifications;

  String? _token;
  String? get token => _token;

  Future<void> init() async {
    try {
      // İzin iste (iOS / Android 13+).
      final settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (settings.authorizationStatus != AuthorizationStatus.authorized) {
        return;
      }

      // Cihaz token'ını al (yalnızca demo amaçlı saklanır).
      _token = await _messaging.getToken();

      // Ön planda gelen mesajlar.
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        // Uygulama açıkken gelen bildirim; burada
        // SnackBar / lokal bildirim gösterilebilir.
        final title = message.notification?.title ?? message.data['title']?.toString() ?? '';
        final body = message.notification?.body ?? message.data['body']?.toString() ?? '';
        if (title.isNotEmpty || body.isNotEmpty) {
          _showLocal(title, body);
        }
      });

      // Kullanıcı bildirime dokunduğunda (uygulama arka plandayken).
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        // İlgili istek detay ekranına yönlendirme yapılabilir.
      });
    } catch (_) {
      // FCM yapılandırılmamışsa sessizce geç.
    }
    _initLocalNotifications();
  }

  Future<void> _initLocalNotifications() async {
    try {
      _localNotifications = FlutterLocalNotificationsPlugin();
      const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosInit = DarwinInitializationSettings();
      await _localNotifications!.initialize(
        const InitializationSettings(android: androidInit, iOS: iosInit),
      );
    } catch (_) {
      // Web platformunda yerel bildirim desteklenmez.
    }
  }

  Future<void> _showLocal(String title, String body) async {
    try {
      await _localNotifications?.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'paylas_channel',
            'Paylaş Bildirimleri',
            channelDescription: 'Yeni istek ve durum değişikliği bildirimleri',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    } catch (_) {}
  }

  /// Uygulama içi bir olayı bildirime dönüştürür.
  /// Yeni istek, durum değişikliği vb. yerlerde çağrılır.
  ///
  /// Gerçek bir backend olduğunda bu metodun HTTP üzerinden
  /// Firebase Cloud Messaging API'sine istek atması gerekir; şimdilik
  /// DemoStore kaydı + yerel bildirim ile simüle edilir.
  Future<void> sendNotification({
    required String title,
    required String body,
  }) async {
    // 1) Uygulama içi bildirim listesine kaydet.
    DemoStore.instance.addNotification(title, body);
    // 2) Yerel (push simülasyonu) bildirim göster.
    await _showLocal(title, body);
  }
}
