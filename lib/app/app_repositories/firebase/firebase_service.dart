// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter/foundation.dart';
//
// class FirebaseService {
//   final FirebaseMessaging _messaging = FirebaseMessaging.instance;
//   static final FlutterLocalNotificationsPlugin _localNotifications =
//   FlutterLocalNotificationsPlugin();
//
//   Future<void> init() async {
//     await requestNotificationPermission();
//     await initLocalNotification();
//
//     FirebaseMessaging.onMessage.listen(handleForegroundMessage);
//     FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);
//
//     String? token = await _messaging.getToken();
//     print("📌 FCM TOKEN: $token");
//   }
//
//   Future<void> requestNotificationPermission() async {
//     NotificationSettings settings = await _messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     print("🔔 Permission: ${settings.authorizationStatus}");
//   }
//
//   Future<void> initLocalNotification() async {
//     const AndroidInitializationSettings androidSettings =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const InitializationSettings settings =
//     InitializationSettings(android: androidSettings);
//
//     await _localNotifications.initialize(settings);
//
//     // 🔥 REQUIRED FOR ANDROID 13+
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'high_importance_channel',
//       'High Importance Notifications',
//       importance: Importance.max,
//     );
//
//     await _localNotifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//   }
//
//   void handleForegroundMessage(RemoteMessage message) {
//     print("🟡 Foreground Notification: ${message.notification?.title}");
//
//     _localNotifications.show(
//       0,
//       message.notification?.title,
//       message.notification?.body,
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'high_importance_channel',
//           'High Importance Notifications',
//           importance: Importance.max,
//           priority: Priority.high,
//         ),
//       ),
//     );
//   }
//
//   void _handleNotificationTap(RemoteMessage message) {
//     print("📲 User tapped notification: ${message.data}");
//   }
// }

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'default_firebase.dart';
//
// class FirebaseService {
//   static final FirebaseService _instance = FirebaseService._internal();
//   factory FirebaseService() => _instance;
//   FirebaseService._internal();
//
//   final FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin localNotifications =
//   FlutterLocalNotificationsPlugin();
//
//   // Background Handler ( MUST be top-level )
//   @pragma('vm:entry-point')
//   static Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//     debugPrint("📩 Background Message: ${message.notification?.title}");
//
//     // show local notification
//     FirebaseService()._showLocalNotification(message);
//   }
//
//   Future<void> init() async {
//     // Init Firebase
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//
//     // 1. Notification Permission
//     await messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     // 2. Local Notification Setup
//     await _initLocalNotification();
//
//     // 3. Foreground Messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       debugPrint("🟩 Foreground Message: ${message.notification?.title}");
//       _showLocalNotification(message);
//     });
//
//     // 4. Background Messages
//     FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
//
//     // 5. When App is Opened by Notification (Background → Foreground)
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       debugPrint("➡️ Notification tapped (Background): ${message.data}");
//     });
//
//     // 6. When App is Launched from Terminated via Notification
//     RemoteMessage? initialMsg = await messaging.getInitialMessage();
//     if (initialMsg != null) {
//       debugPrint("🟥 Launched from Terminated by Notification");
//       debugPrint(initialMsg.data.toString());
//     }
//
//     // 7. FCM Token
//     final token = await messaging.getToken();
//     debugPrint("🔑 FCM Token: $token");
//   }
//
//   // Initialize local notifications
//   Future<void> _initLocalNotification() async {
//     const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const initSettings = InitializationSettings(
//       android: androidInit,
//     );
//
//     await localNotifications.initialize(initSettings);
//
//     // Android Notification Channel ( REQUIRED )
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'default_channel',
//       'Default Notifications',
//       description: 'This channel is used for app notifications',
//       importance: Importance.max,
//     );
//
//     await localNotifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//   }
//
//   // Show notifications in foreground + background handler
//   Future<void> _showLocalNotification(RemoteMessage message) async {
//     const androidDetails = AndroidNotificationDetails(
//       'default_channel',
//       'Default Notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//       playSound: true,
//     );
//
//     const notificationDetails = NotificationDetails(android: androidDetails);
//
//     await localNotifications.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique ID
//       message.notification?.title ?? message.data['title'],
//       message.notification?.body ?? message.data['body'],
//       notificationDetails,
//       payload: message.data.toString(),
//     );
//   }
// }

/*import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'default_firebase.dart';
import 'dart:convert';


class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() => _instance;

  FirebaseService._internal();

  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin localNotifications =
  FlutterLocalNotificationsPlugin();

// Background Handler ( MUST be top-level )
  @pragma('vm:entry-point')
  static Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
    debugPrint("🔁 [Background Handler] Starting...");
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint("📩 [Background Handler] Message received: ${message.notification
        ?.title}");
    debugPrint("📄 [Background Handler] Data: ${message.data}");


// show local notification
    FirebaseService()._showLocalNotification(message);
    debugPrint("✅ [Background Handler] Local notification triggered");
  }

  Future<void> init() async {
    debugPrint("🔁 [FirebaseService] Initializing Firebase...");
// Init Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint("✅ [FirebaseService] Firebase initialized");


// 1. Notification Permission
    debugPrint("🔔 [FirebaseService] Requesting notification permissions...");
    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint(
        "✅ [FirebaseService] Permissions: ${settings.authorizationStatus}");

// 2. Local Notification Setup
    debugPrint("🔧 [FirebaseService] Initializing local notifications...");
    await _initLocalNotification();
    debugPrint("✅ [FirebaseService] Local notifications initialized");

// 3. Foreground Messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint(
          "🟩 [Foreground] Message received: ${message.notification?.title}");
      debugPrint("📄 [Foreground] Data: ${message.data}");
      _showLocalNotification(message);
      debugPrint("✅ [Foreground] Local notification shown");
    });

// 4. Background Messages
    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);
    debugPrint("🟦 [FirebaseService] Background handler registered");

// 5. When App is Opened by Notification (Background → Foreground)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("➡️ [Notification Tapped] Background → Foreground");
      debugPrint("📄 [Notification Tapped] Data: ${message.data}");
    });

// 6. When App is Launched from Terminated via Notification
    debugPrint("🟥 [FirebaseService] Checking for initial message...");
    RemoteMessage? initialMsg = await messaging.getInitialMessage();
    if (initialMsg != null) {
      debugPrint("🟥 [Terminated → Opened] Message received");
      debugPrint("📄 [Terminated → Opened] Data: ${initialMsg.data}");
      _showLocalNotification(initialMsg);
      debugPrint("✅ [Terminated → Opened] Local notification shown");
    } else {
      debugPrint("ℹ️ [FirebaseService] No initial message");
    }

// 7. FCM Token
    final token = await messaging.getToken();
    debugPrint("🔑 [FirebaseService] FCM Token: $token");

// Optional: handle token refresh
    messaging.onTokenRefresh.listen((newToken) {
      debugPrint("🔁 [FirebaseService] FCM Token refreshed: $newToken");
    });
  }

// Initialize local notifications
  Future<void> _initLocalNotification() async {
    debugPrint("🔧 [LocalNotification] Setting up Android initialization...");
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');


    const initSettings = InitializationSettings(
      android: androidInit,
    );

    await localNotifications.initialize(initSettings,
        onDidReceiveNotificationResponse: (response) {
          debugPrint("📲 [LocalNotification] User tapped notification: ${response
              .payload}");
        });

// Android Notification Channel ( REQUIRED )
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'default_channel',
      'Default Notifications',
      description: 'This channel is used for app notifications',
      importance: Importance.max,
    );

    await localNotifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    debugPrint("✅ [LocalNotification] Channel '${channel.id}' created");
  }

// Show notifications in foreground + background handler
  Future<void> _showLocalNotification(RemoteMessage message) async {
    debugPrint("🔔 [LocalNotification] Showing notification...");
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'Default Notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await localNotifications.show(
      DateTime
          .now()
          .millisecondsSinceEpoch ~/ 1000, // unique ID
      message.notification?.title ?? message.data['title'],
      message.notification?.body ?? message.data['body'],
      notificationDetails,
      payload: message.data.toString(),
    );
    debugPrint("✅ [LocalNotification] Notification shown with payload: ${message
        .data}");
  }

  // 🔸 Background message handler
  @pragma('vm:entry-point')
  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    debugPrint("📥 [BG] Background message received");
    debugPrint("📦 Data: ${message.data}");
    debugPrint("📍 Title: ${message.notification?.title}");
    debugPrint("📝 Body: ${message.notification?.body}");
  }

  // 🔸 Foreground message handler
  void _onMessage(RemoteMessage message) async {
    debugPrint("💬 [FG] Message received");
    debugPrint("📍 Title: ${message.notification?.title}");
    debugPrint("📝 Body: ${message.notification?.body}");
    debugPrint("📦 Data: ${message.data}");

    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null && android != null) {
      const androidDetails = AndroidNotificationDetails(
        'default_channel_id',
        'Default Channel',
        channelDescription: 'Default channel for app notifications',
        importance: Importance.max,
        priority: Priority.high,
      );

      const platformDetails = NotificationDetails(android: androidDetails);

      // Encode payload
      final payload = jsonEncode(message.data);

      await localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        platformDetails,
        payload: payload,
      );

      debugPrint("🔔 [FG] Local notification displayed successfully.");
    }
  }
}*/

// firebase_service.dart
/*import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'default_firebase.dart';
import '../network/api_service/api_service.dart';
import '../../app_utils/api_constants/api_constants.dart';

import 'dart:convert';
import 'package:talent_force_recruiter/app/app_exports/app_exports.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:talent_force_recruiter/app/app_utils/api_constants/api_constants.dart';
import '../network/api_service/api_service.dart';
import '../local/sharedPreferences_helper.dart';
import 'default_firebase.dart';

var apiService = ApiService.apiService;

class FirebaseService {
  // Singleton
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService({FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin}) {
    if (flutterLocalNotificationsPlugin != null) {
      _instance._localNotifications = flutterLocalNotificationsPlugin;
    }
    return _instance;
  }

  FirebaseService._internal();

  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  static const String channelId = 'default_channel';
  static const String channelName = 'Default Notifications';

  /// INIT — call once from main AFTER firebase init
  Future<void> init() async {
    debugPrint('🔁 [FirebaseService] init() started');

    // -----------------------------------------------------------
    // 1️⃣ REQUEST NOTIFICATION PERMISSIONS
    // -----------------------------------------------------------
    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint("🔔 Permission = ${settings.authorizationStatus}");

    // -----------------------------------------------------------
    // 2️⃣ FOREGROUND LISTENER
    // -----------------------------------------------------------
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint("📍 Title: ${message.notification?.title}");
      debugPrint("📝 Body: ${message.notification?.body}");
      debugPrint('🟩 [FG] Message: ${message.data}');
      await showLocalNotificationFromForeground(message);
    });

    // -----------------------------------------------------------
    // 3️⃣ NOTIFICATION TAP HANDLER
    // -----------------------------------------------------------
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("➡️ Notification tapped: ${message.data}");
    });

    // -----------------------------------------------------------
    // 4️⃣ FETCH CURRENT FCM TOKEN
    // -----------------------------------------------------------
    final token = await messaging.getToken();
    debugPrint('🔑 FCM Token = $token');

    // Send to backend only if logged in
    await _sendTokenIfUserLoggedIn(token);

    // -----------------------------------------------------------
    // 5️⃣ LISTEN FOR TOKEN REFRESH
    // -----------------------------------------------------------
    messaging.onTokenRefresh.listen((newToken) async {
      debugPrint("🔁 Token Refreshed = $newToken");
      await _sendTokenIfUserLoggedIn(newToken);
    });

    debugPrint('✅ [FirebaseService] init() finished');
  }

  // =============================================================
  // SEND TOKEN ONLY IF USER LOGGED IN USING SHARED PREF HELPER
  // =============================================================
  Future<void> _sendTokenIfUserLoggedIn(String? fcmToken) async {
    if (fcmToken == null) return;

    final isLoggedIn = await sharedPreferencesHelper.getIsLogin();
    final accessToken = await sharedPreferencesHelper.getAccessToken();

    debugPrint("👀 isLoggedIn = $isLoggedIn | accessToken = $accessToken");

    if (isLoggedIn == true && accessToken != null && accessToken.isNotEmpty) {
      debugPrint("🟢 User logged in → Sending FCM token");
      sendFCMTokenToServer(fcmToken);
    } else {
      debugPrint("⚪ User NOT logged in → Skipping FCM token send");
    }
  }

  // =============================================================
  // FOREGROUND LOCAL NOTIFICATION
  // =============================================================
  Future<void> showLocalNotificationFromForeground(RemoteMessage message) async {
    final title = message.notification?.title ?? message.data["title"]?.toString();
    final body = message.notification?.body ?? message.data["body"]?.toString();
    final payload = jsonEncode(message.data);

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: 'Default app notification channel',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    final platformDetails = NotificationDetails(android: androidDetails);

    try {
      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        platformDetails,
        payload: payload,
      );
      debugPrint("✅ Foreground notification shown");
    } catch (e, st) {
      debugPrint("❌ Error showing foreground notification: $e\n$st");
    }
  }

  // =============================================================
  // BACKGROUND LOCAL NOTIFICATION
  // =============================================================
  Future<void> showLocalNotificationFromBackground(RemoteMessage message) async {
    final title = message.notification?.title ?? message.data["title"]?.toString();
    final body = message.notification?.body ?? message.data["body"]?.toString();
    final payload = jsonEncode(message.data);

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: 'Background notification channel',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    try {
      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        NotificationDetails(android: androidDetails),
        payload: payload,
      );
      debugPrint("✅ Background notification shown");
    } catch (e, st) {
      debugPrint("❌ Error showing background notification: $e\n$st");
    }
  }

  // =============================================================
  // SEND FCM TOKEN TO BACKEND
  // =============================================================
  void sendFCMTokenToServer(String token) async {
    try {
      final response = await apiService.performPostRequest(
        endpoint: ApiConstants.sendFcmTokenToBackEnd,
        requestBody: {"fcm_token": token},
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      debugPrint("🟢 Token sent to backend: $response");
    } catch (e) {
      debugPrint("❌ Error sending FCM token: $e");
    }
  }


  void handleNotificationTap(Map<String, dynamic> data){
    debugPrint("📲 User tapped notification");
  }
}*/

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import '../../app_routes/app_routes/app_routes.dart';
import '../local/sharedPreferences_helper.dart';
import '../network/api_service/api_service.dart';
import '../../app_utils/api_constants/api_constants.dart';
import '../model/applicant_model.dart';
import '../../app_modules/app_application/admin_subscription_plan/ActiveSubscriptionController.dart';
import 'crashlytics_service.dart';

var apiService = ApiService.apiService;

class FirebaseService {
  // Singleton
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService({FlutterLocalNotificationsPlugin? notifications}) {
    if (notifications != null) {
      _instance._localNotifications = notifications;
    }
    return _instance;
  }

  FirebaseService._internal();

  final FirebaseMessaging messaging = FirebaseMessaging.instance;
  FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  static const String channelId = 'default_channel';
  static const String channelName = 'Default Notifications';

  // ------------------------------------------------------
  // PENDING NOTIFICATION (for app launch from terminated)
  // ------------------------------------------------------
  static Map<String, dynamic>? _pendingNotificationData;
  static String? _pendingNotificationTitle;

  /// Store notification data to process after HomeScreen is ready
  static void setPendingNotification(Map<String, dynamic> data, {String? title}) {
    _pendingNotificationData = data;
    _pendingNotificationTitle = title;
    debugPrint("📌 Pending notification stored: $data");
  }

  /// Check if there's a pending notification
  static bool hasPendingNotification() {
    return _pendingNotificationData != null;
  }

  /// Process pending notification (call from HomeScreenController after data is ready)
  static void processPendingNotification() {
    if (_pendingNotificationData != null) {
      debugPrint("🚀 Processing pending notification...");
      FirebaseService().handleNotificationTap(
        _pendingNotificationData!,
        notificationTitle: _pendingNotificationTitle,
      );
      // Clear after processing
      _pendingNotificationData = null;
      _pendingNotificationTitle = null;
    }
  }

  /// Clear pending notification without processing
  static void clearPendingNotification() {
    _pendingNotificationData = null;
    _pendingNotificationTitle = null;
  }

  // ------------------------------------------------------
  // INIT
  // ------------------------------------------------------
  Future<void> init() async {
    debugPrint('🚀 FirebaseService init() started');
    CrashlyticsService.log('FirebaseService init started');

    try {
      await messaging.requestPermission(alert: true, badge: true, sound: true);
      CrashlyticsService.log('Notification permission requested');
    } catch (e, stack) {
      CrashlyticsService.recordError(e, stack, reason: 'Error requesting notification permission');
    }




    // Foreground message listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint("📩 Foreground message: ${message.data}");
      CrashlyticsService.log('Foreground notification received: ${message.notification?.title}');
      CrashlyticsService.setCustomKey('last_notification_title', message.notification?.title ?? 'N/A');
      await showLocalNotification(message);
    });

    // FCM TOKEN
    try {
      final token = await messaging.getToken();
      debugPrint("🔑 FCM Token: $token");
      CrashlyticsService.log('FCM token obtained successfully');
      await _sendTokenIfLoggedIn(token);
    } catch (e, stack) {
      CrashlyticsService.recordError(e, stack, reason: 'Error getting FCM token');
    }

    messaging.onTokenRefresh.listen((newToken) async {
      debugPrint("♻️ Token refreshed: $newToken");
      CrashlyticsService.log('FCM token refreshed');
      await _sendTokenIfLoggedIn(newToken);
    });

    debugPrint('✅ FirebaseService initialized');
    CrashlyticsService.log('FirebaseService init completed');
  }

  // ------------------------------------------------------
  // Send token only when logged in
  // ------------------------------------------------------
  Future<void> _sendTokenIfLoggedIn(String? token) async {
    if (token == null) return;

    final isLoggedIn = await sharedPreferencesHelper.getIsLogin();
    final accessToken = await sharedPreferencesHelper.getAccessToken();

    if (isLoggedIn == true && accessToken != null && accessToken.isNotEmpty) {
      sendFCMTokenToServer(token);
    } else {
      debugPrint("⚪ Not logged in → token not sent");
    }
  }

  // ------------------------------------------------------
  // Foreground notifications
  // ------------------------------------------------------
  Future<void> showLocalNotification(RemoteMessage message) async {
    final title =
        message.notification?.title ?? message.data["title"]?.toString();
    final body = message.notification?.body ?? message.data["body"]?.toString();

    // Include notification title in payload for tap handling
    final payloadData = Map<String, dynamic>.from(message.data);
    payloadData['_notification_title'] = title;
    final payload = jsonEncode(payloadData);

    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: 'Default channel for notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const details = NotificationDetails(android: androidDetails);

    try {
      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        details,
        payload: payload,
      );
      CrashlyticsService.log('Local notification displayed: $title');
    } catch (e, stack) {
      CrashlyticsService.recordError(e, stack, reason: 'Error showing local notification');
    }
  }

  // ------------------------------------------------------
  // LOCAL notification tap (foreground only)
  // ------------------------------------------------------
  void handleLocalNotificationTap(NotificationResponse response) {
    CrashlyticsService.log('Local notification tapped');
    try {
      if (response.payload != null && response.payload!.isNotEmpty) {
        final data = jsonDecode(response.payload!) as Map<String, dynamic>;
        // Extract the notification title we stored in the payload
        final notificationTitle = data.remove('_notification_title') as String?;
        handleNotificationTap(data, notificationTitle: notificationTitle);
      }
    } catch (e, stack) {
      CrashlyticsService.recordError(e, stack, reason: 'Error handling local notification tap');
    }
  }

  // ------------------------------------------------------
  // Navigate on notification tap
  // ------------------------------------------------------


  void handleNotificationTap(Map<String, dynamic> data, {String? notificationTitle}) async {
    debugPrint("📲 User tapped notification → $data");

    final int applicationId =
        int.tryParse(data["application_id"]?.toString() ?? "") ?? 0;

    // Support both 'job_id' and 'job_post_id' field names
    final int jobId =
        int.tryParse(data["job_id"]?.toString() ?? "") ??
        int.tryParse(data["job_post_id"]?.toString() ?? "") ?? 0;

    // Use notification title if provided, otherwise check data payload
    final String title = (notificationTitle ?? data["title"] ?? "").toString().toLowerCase();

    // Check for demo video in both locations: direct and inside demo_class
    final demoVideo = data["demo_video"] ?? _extractDemoVideo(data["demo_class"]);

    debugPrint("📌 Title: $title");
    debugPrint("📌 Application ID: $applicationId");
    debugPrint("📌 Job ID: $jobId");
    debugPrint("📌 Demo Video: $demoVideo");

    if (applicationId == 0) {
      debugPrint("❌ Invalid application_id");
      return;
    }

    /// 🔥 FINAL ROUTING LOGIC
    if (title.contains("new job application")) {
      debugPrint("➡️ Navigate → AllApplicantsDetail (new application)");
      await _navigateToApplicantDetail(applicationId, jobId);

    } else if (_hasDemoVideoUploaded(demoVideo)) {
      debugPrint("➡️ Navigate → DemoVideoScreen (demo uploaded)");
      Get.toNamed(
        AppRoutes.demoVideoScreen,
        arguments: {
          "fromNotification": true,
          "application_id": applicationId,
          "job_id": jobId,
        },
      );

    } else {
      // Default: navigate to applicant detail for new applications
      debugPrint("➡️ Default → AllApplicantsDetail");
      await _navigateToApplicantDetail(applicationId, jobId);
    }
  }

  /// Extract demo_video from demo_class object if it exists
  dynamic _extractDemoVideo(dynamic demoClass) {
    if (demoClass == null) return null;

    try {
      Map<String, dynamic> demoClassMap;
      if (demoClass is String) {
        demoClassMap = jsonDecode(demoClass);
      } else if (demoClass is Map) {
        demoClassMap = Map<String, dynamic>.from(demoClass);
      } else {
        return null;
      }
      return demoClassMap["demo_video"];
    } catch (e) {
      debugPrint("⚠️ Error parsing demo_class: $e");
      return null;
    }
  }

  /// Check if demo video has actually been uploaded (has a valid URL)
  bool _hasDemoVideoUploaded(dynamic demoVideo) {
    if (demoVideo == null) return false;

    try {
      Map<String, dynamic> videoMap;
      if (demoVideo is String) {
        videoMap = jsonDecode(demoVideo);
      } else if (demoVideo is Map) {
        videoMap = Map<String, dynamic>.from(demoVideo);
      } else {
        return false;
      }

      final url = videoMap["url"]?.toString() ?? "";
      return url.isNotEmpty;
    } catch (e) {
      debugPrint("⚠️ Error parsing demo_video: $e");
      return false;
    }
  }

  // void handleNotificationTap(Map<String, dynamic> data) async {
  //   debugPrint("📲 User tapped notification → $data");
  //   CrashlyticsService.log('Notification tapped with data: $data');
  //
  //   try {
  //     // Extract notification data
  //     final applicationId =
  //         int.tryParse(data["application_id"]?.toString() ?? "") ?? 0;
  //     final jobId =
  //         int.tryParse(data["job_id"]?.toString() ?? "") ?? 0;
  //
  //     // Check notification type
  //     final isNewApplication = data["is_new_application"] == true ||
  //         data["is_new_application"] == "true" ||
  //         data["is_new_application"] == 1 ||
  //         data["is_new_application"] == "1";
  //
  //     final isDemoUploaded = data["is_demo_uploaded"] == true ||
  //         data["is_demo_uploaded"] == "true" ||
  //         data["is_demo_uploaded"] == 1 ||
  //         data["is_demo_uploaded"] == "1";
  //
  //     debugPrint("📌 Application ID: $applicationId");
  //     debugPrint("📌 Job ID: $jobId");
  //     debugPrint("📌 Is New Application: $isNewApplication");
  //     debugPrint("📌 Is Demo Uploaded: $isDemoUploaded");
  //
  //     if (applicationId == 0) {
  //       debugPrint("❌ Invalid application_id in notification data");
  //       CrashlyticsService.log('Invalid application_id in notification');
  //       CrashlyticsService.setCustomKey('notification_data', data.toString());
  //       return;
  //     }
  //
  //     if (jobId == 0) {
  //       debugPrint("❌ Invalid job_id in notification data");
  //       CrashlyticsService.log('Invalid job_id in notification');
  //       // Still try to navigate to demo video as fallback
  //       Get.toNamed(
  //         AppRoutes.demoVideoScreen,
  //         arguments: {
  //           "fromNotification": true,
  //           "application_id": applicationId,
  //         },
  //       );
  //       return;
  //     }
  //
  //     // Navigate based on notification type
  //     if (isNewApplication) {
  //       debugPrint("🔔 New Job Application - navigating to Applicant Detail");
  //       CrashlyticsService.log('Navigating to ApplicantDetail for new application');
  //
  //       // Fetch applicant and navigate to detail screen
  //       await _navigateToApplicantDetail(applicationId, jobId);
  //     } else if (isDemoUploaded) {
  //       debugPrint("🔔 Demo Uploaded - navigating to DemoVideoScreen");
  //       CrashlyticsService.log('Navigating to DemoVideoScreen: $applicationId');
  //
  //       Get.toNamed(
  //         AppRoutes.demoVideoScreen,
  //         arguments: {
  //           "fromNotification": true,
  //           "application_id": applicationId,
  //           "job_id": jobId,
  //         },
  //       );
  //     } else {
  //       // Default: navigate to demo video screen
  //       debugPrint("🔔 Default - navigating to DemoVideoScreen");
  //       Get.toNamed(
  //         AppRoutes.demoVideoScreen,
  //         arguments: {
  //           "fromNotification": true,
  //           "application_id": applicationId,
  //           "job_id": jobId,
  //         },
  //       );
  //     }
  //   } catch (e, stack) {
  //     debugPrint("❌ Navigation error: $e");
  //     CrashlyticsService.recordError(e, stack, reason: 'Error navigating from notification tap');
  //   }
  // }

  // ------------------------------------------------------
  // Navigate to Applicant Detail (for new job applications)
  // ------------------------------------------------------
  Future<void> _navigateToApplicantDetail(int applicationId, int jobId) async {
    try {
      // Show loading
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      // Get active plan ID
      int? planId;
      try {
        if (Get.isRegistered<ActiveSubscriptionController>()) {
          final activeSubCtrl = Get.find<ActiveSubscriptionController>();
          planId = activeSubCtrl.activePlan.value?.id;
        }
      } catch (e) {
        debugPrint("⚠️ Could not get plan ID: $e");
      }

      // Try to find applicant in all stages
      final result = await _findApplicantInAnyStage(applicationId, jobId);
      final applicant = result.applicant;
      final resolvedStage = result.stage;

      // Close loading
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (applicant != null) {
        debugPrint("✅ Found applicant, navigating to detail");
        Get.toNamed(
          AppRoutes.allApplicantsDetail,
          arguments: {
            'candidate': applicant,
            'jobId': jobId,
            'planId': planId,
            'sourceTab': 0,
            'fromNotification': true,
            'currentStage': resolvedStage,
          },
        );
      } else {
        debugPrint("❌ Applicant not found");
        Get.snackbar('Error', 'Applicant not found');
      }
    } catch (e, stack) {
      if (Get.isDialogOpen == true) {
        Get.back();
      }
      debugPrint("❌ Error: $e");
      CrashlyticsService.recordError(e, stack, reason: 'Error navigating to applicant detail from push');
    }
  }

  // ------------------------------------------------------
  // Find applicant across all stages
  // ------------------------------------------------------
  Future<({ApplicantModel? applicant, String stage})> _findApplicantInAnyStage(
      int applicationId,
      int jobId,
      ) async {
    const stages = ['all', 'demo request', 'interview', 'selected', 'not selected'];

    for (final stage in stages) {
      debugPrint("🔍 Trying stage: '$stage'...");
      final applicant = await _fetchApplicant(applicationId, jobId, stage);
      if (applicant != null) {
        return (applicant: applicant, stage: _mapCurrentStatusToStage(applicant.currentStatus));
      }
    }

    return (applicant: null, stage: 'all');
  }

  // ------------------------------------------------------
  // Fetch applicant by stage
  // ------------------------------------------------------
  Future<ApplicantModel?> _fetchApplicant(int applicationId, int jobId, String stage) async {
    try {
      final endpoint = "${ApiConstants.jobFilterStagesApplications}/$jobId"
          "?stage=${Uri.encodeComponent(stage)}"
          "&limit=100"
          "&offset=0";

      final response = await apiService.performGetRequest(
        endPoint: endpoint,
        successFromJson: (json) => json,
        errorFromJson: (json) => json,
      );

      if (response["status"] == "Success" && response["data"] != null) {
        final dataList = response["data"] as List;
        for (var item in dataList) {
          if (item["application_id"] == applicationId) {
            debugPrint("✅ Found applicant in '$stage' stage");
            return ApplicantModel.fromJson(item);
          }
        }
      }
      return null;
    } catch (e) {
      debugPrint("❌ Error fetching applicant: $e");
      return null;
    }
  }

  // ------------------------------------------------------
  // Map current_status to stage
  // ------------------------------------------------------
  String _mapCurrentStatusToStage(String currentStatus) {
    final status = currentStatus.toLowerCase().trim();
    switch (status) {
      case 'demo request':
      case 'demo_request':
      case 'demo requested':
        return 'demo request';
      case 'interview':
      case 'interview scheduled':
        return 'interview';
      case 'selected':
        return 'selected';
      case 'not selected':
      case 'not_selected':
      case 'rejected':
        return 'not selected';
      default:
        return 'all';
    }
  }

  // ------------------------------------------------------
  // BG notification display
  // ------------------------------------------------------
  Future<void> showLocalNotificationFromBackground(
      RemoteMessage message,
      ) async {
    final title =
        message.notification?.title ?? message.data["title"]?.toString();
    final body = message.notification?.body ?? message.data["body"]?.toString();

    // Include notification title in payload for tap handling
    final payloadData = Map<String, dynamic>.from(message.data);
    payloadData['_notification_title'] = title;
    final payload = jsonEncode(payloadData);

    const androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: 'Default channel for notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    try {
      await _localNotifications.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        NotificationDetails(android: androidDetails),
        payload: payload,
      );
      CrashlyticsService.log('Background notification displayed: $title');
    } catch (e, stack) {
      CrashlyticsService.recordError(e, stack, reason: 'Error showing background notification');
    }
  }

  // ------------------------------------------------------
  // Send FCM token to backend
  // ------------------------------------------------------
  void sendFCMTokenToServer(String token) async {
    CrashlyticsService.log('Sending FCM token to server');
    try {
      final response = await apiService.performPostRequest(
        endpoint: ApiConstants.sendFcmTokenToBackEnd,
        requestBody: {"fcm_token": token},
        successFromJson: (data) => data,
        errorFromJson: (data) => data,
      );

      debugPrint("🟢 Token sent to server: $response");
      CrashlyticsService.log('FCM token sent to server successfully');
    } catch (e, stack) {
      debugPrint("❌ Token send error: $e");
      CrashlyticsService.logApiError(
        endpoint: ApiConstants.sendFcmTokenToBackEnd,
        error: e,
        stack: stack,
      );
    }
  }
}

