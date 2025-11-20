import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safesteps/helper/server_key.dart';
import 'package:safesteps/providers/user_provider.dart';
import 'package:safesteps/services/auth.dart';
import 'package:safesteps/view/init_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

final sharedPreferencesProvider = Provider((ref) async {
  return await SharedPreferences.getInstance();
});

final fcmNotificationServiceProvider = Provider((ref) async {
  final authService = ref.watch(authControllerProvider);
  final firestore = FirebaseFirestore.instance;
  final pref = await ref.read(sharedPreferencesProvider);
  return FcmNotificationService.instance
    ..initializeDependencies(authService, firestore, ref, pref);
});

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await FcmNotificationService.instance._setupNotificationChannels();
  await FcmNotificationService.instance._showLocalNotification(message);
}

class FcmNotificationService {
  FcmNotificationService._();
  static final FcmNotificationService instance = FcmNotificationService._();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  late final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
  late final AndroidNotificationChannel _channel;
  String? _currentToken;
  bool _isFlutterLocalNotificationsInitialized = false;

  late AuthServices _authController;
  late FirebaseFirestore _firestore;
  late SharedPreferences _pref;
  late Ref _ref;
  late BuildContext _context;

  void initializeDependencies(AuthServices authController,
      FirebaseFirestore firestore, Ref ref, SharedPreferences pref) {
    _authController = authController;
    _firestore = firestore;
    _ref = ref;
    _pref = pref;
    _currentToken = _pref.getString("fcm_token");
  }

  Future<void> initialize(BuildContext context) async {
    _context = context;
    await _setupNotificationChannels();
    await _requestPermissions();
    await _setupInteractedMessage();
    if (FirebaseAuth.instance.currentUser != null) {
      await _getFCMToken();
    }

    // Listen for auth changes
    _authController.authStateChange.listen((user) async {
      if (user != null) {
        await _getFCMToken();
      } else {
        await _clearToken();
      }
    });

    FirebaseMessaging.onMessage.listen(
      (message) {
        RemoteNotification? notification = message.notification;
        AndroidNotification? android = message.notification?.android;

        if (kDebugMode) {
          print("notifications title:${notification?.title}");
          print("notifications body:${notification?.body}");
          print('count:${android?.count}');
          print('data:${message.data.toString()}');
        }

        if (Platform.isIOS) {
          forgroundMessage();
        }

        if (Platform.isAndroid) {
          _handleForegroundMessage(message);
        }
      },
    );
  }

  Future<void> _setupNotificationChannels() async {
    if (_isFlutterLocalNotificationsInitialized) {
      return;
    }
    _channel = const AndroidNotificationChannel(
      'alert_channel',
      'Alert Notifications',
      description: 'Channel for alert notifications',
      importance: Importance.max,
    );

    _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
    await _initializeLocalNotifications();
    _isFlutterLocalNotificationsInitialized = true;
  }

  Future<void> _requestPermissions() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    debugPrint(
        'Notification permission status: ${settings.authorizationStatus}');
  }

  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        _handleNotificationTap(details.payload);
      },
    );
  }

  Future<void> _setupInteractedMessage() async {
    // Handle when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _handleBackgroundMessage(message);
    });

    // Handle when app is terminated
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        _handleBackgroundMessage(message);
      }
    });
  }

  Future<void> _getFCMToken() async {
    try {
      final token = await _firebaseMessaging.getToken();
      log("Original FCM ${token!}");
      if (token == _currentToken) return;

      _currentToken = token;
      debugPrint('FCM Token: $token');
      log('FCM Token: $token');
      await _saveTokenToFirestore(token);
      await _cacheTokenLocally(token);

      _firebaseMessaging.onTokenRefresh.listen((newToken) async {
        if (newToken != _currentToken) {
          _currentToken = newToken;
          debugPrint('FCM Token refreshed: $newToken');
          await _saveTokenToFirestore(newToken);
          await _cacheTokenLocally(newToken);
        }
      });
    } catch (e) {
      log('Error getting FCM token: $e');
      debugPrint('Error getting FCM token: $e');
      _handleTokenError(e);
    }
  }

  Future<void> _clearToken() async {
    if (_currentToken == null) return;
    try {
      final user = _ref.read(userProvider);
      if (user != null) {
        await _firestore.collection('users').doc(user.userId).update({
          'fcmToken': "",
        });
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('fcm_token');

      log('NotificationService FCM token and database cleared and');
      debugPrint('FCM token cleared');
    } catch (e) {
      log('Error clearing FCM token: $e');
      debugPrint('Error clearing FCM token: $e');
    }
    _currentToken = null;
  }

  Future<void> _saveTokenToFirestore(String token) async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        log('No authenticated user to save FCM token for');
        debugPrint('No authenticated user to save FCM token for');
        return;
      }
      await _firestore.collection('users').doc(currentUser.uid).update({
        'fcmToken': token,
      });
      _ref.read(userProvider.notifier).update(
            (state) => state!.copyWith(fcmToken: token),
          );
      debugPrint('FCM token saved to Firestore');
      log('FCM token saved to Firestore');
    } catch (e) {
      debugPrint('Error saving FCM token to Firestore: $e');
      log('Error saving FCM token to Firestore: $e');
    }
  }

  Future<void> _cacheTokenLocally(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcm_token', token);
    log('FCM token cached locally');
    debugPrint('FCM token cached locally');
  }

  Future<void> _handleTokenError(dynamic error) async {
    debugPrint('FCM token error handled: $error');
    await Future.delayed(const Duration(seconds: 30));
    await _getFCMToken();
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    debugPrint('Handling foreground message: ${message.messageId}');
    await _showLocalNotification(message);
  }

  Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    debugPrint('Handling background message: ${message.messageId}');
    _navigateToHomeScreen();
  }

  Future forgroundMessage() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  void _navigateToHomeScreen() {
    // Use Navigator.of with a navigatorKey or context
    Navigator.of(_context).push(MaterialPageRoute(
      builder: (context) => const InitScreen(),
    ));
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null) {
      final notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          icon: android?.smallIcon,
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );

      await _flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        notificationDetails,
        payload: jsonEncode(message.data),
      );
    }
  }

  void _handleNotificationTap(String? payload) {
    if (payload != null) {
      try {
        final data = jsonDecode(payload) as Map<String, dynamic>;
        if (data['type'] == 'alert') {
          _navigateToHomeScreen();
        }
      } catch (e) {
        debugPrint('Error parsing notification payload: $e');
      }
    }
  }

  Future<void> sendAlertNotification({
    required String receiverToken,
    required String requestId,
    required String senderId,
    required String senderName,
  }) async {
    try {
      log("Inside sendCollabNotification");
      String serverKey = await GetServerKey().getServerKeyToken();
      log("notification server key => $serverKey");
      String url =
          "https://fcm.googleapis.com/v1/projects/safesteps-32a99/messages:send";

      var headers = <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $serverKey',
      };

      Map<String, dynamic> message = {
        "message": {
          "token": receiverToken,
          "notification": {
            "body":
                "Help Needed! $senderName is in danger. Please track my live location and contact me immediately.",
            "title": 'Alert! Help needed.'
          },
          "data": {
            "type": 'alert',
            "requestId": requestId,
            "senderId": senderId,
            "senderName": senderName,
          },
        }
      };

      final http.Response response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        log("Notification Send Successfully!");
      } else {
        log("Notification not send!");
      }
    } catch (e) {
      log('Error sending collab notification: $e');
      debugPrint('Error sending collab notification: $e');
      rethrow;
    }
  }
}
