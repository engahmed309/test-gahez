import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../firebase_options.dart';
import '../constants.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (_) {}
}

class PushNotificationsService {
  PushNotificationsService._();
  static final PushNotificationsService instance = PushNotificationsService._();

  final _fgController = StreamController<RemoteMessage>.broadcast();
  final _openedController = StreamController<RemoteMessage>.broadcast();

  Stream<RemoteMessage> get onMessage => _fgController.stream;
  Stream<RemoteMessage> get onMessageOpenedApp => _openedController.stream;

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    await FirebaseMessaging.instance.setAutoInitEnabled(true);

    await _ensurePermissions();

    // مزامنة التوكن وتخزينه محلياً + تحديثه عند التغيير
    await _syncTokenLocal();
    _wireTokenRefresh();

    // Listeners للرسائل
    FirebaseMessaging.onMessage.listen(_fgController.add);
    FirebaseMessaging.onMessageOpenedApp.listen(_openedController.add);

    _initialized = true;
  }

  Future<void> _ensurePermissions() async {
    if (Platform.isIOS) {
      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
            alert: true,
            badge: true,
            sound: true,
          );
    } else if (Platform.isAndroid) {
      final notifPerm = Permission.notification;
      var status = await notifPerm.status;
      if (status.isDenied || status.isRestricted || status.isLimited) {
        status = await notifPerm.request();
      }
      if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
    }
  }

  Future<void> _syncTokenLocal() async {
    final token = await FirebaseMessaging.instance.getToken();
    await _saveTokenLocally(token);
    // هنا لو عندك API للسيرفر، ابعت التوكن (اختياري):
    // await _sendTokenToServer(token);
  }

  void _wireTokenRefresh() {
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      await _saveTokenLocally(newToken);
      // وبالمثل، ابعته للسيرفر لو عندك:
      // await _sendTokenToServer(newToken);
    });
  }

  Future<void> _saveTokenLocally(String? token) async {
    if (token == null || token.isEmpty) return;
    final box = await Hive.openBox<String>(kFcmBox);
    final current = box.get(kFcmTokenKey);
    if (current != token) {
      await box.put(kFcmTokenKey, token);
    }
  }

  Future<String?> getStoredToken() async {
    final box = await Hive.openBox<String>(kFcmBox);
    return box.get(kFcmTokenKey);
  }

  Future<RemoteMessage?> getInitialMessage() =>
      FirebaseMessaging.instance.getInitialMessage();

  Future<String?> getToken() => FirebaseMessaging.instance.getToken();

  Future<void> dispose() async {
    await _fgController.close();
    await _openedController.close();
  }
}
