/*
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:talent_force_recruiter/app/app_repositories/network/network_connectivity/network_connectivity.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
//
// import 'app/app_modules/app_application/home_screen/controller/home_screen_controller.dart';
// import 'app/app_repositories/local/sharedPreferences_helper.dart';
// import 'package:talent_force_recruiter/app/app_repositories/firebase/firebase_service.dart';
//
// import 'my_app.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//   Get.put<NetworkConnectivity>(NetworkConnectivity(), permanent: true);
//   await sharedPreferencesHelper.init();
//   // await Firebase.initializeApp();
//   //
//   // await FirebaseService().init();
//
//   // Get.put(HomeScreenController(), permanent: true);
//   runApp(const MyApp());
// }


import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'my_app.dart';
import 'package:talent_force_recruiter/app/app_repositories/network/network_connectivity/network_connectivity.dart';
import 'package:talent_force_recruiter/app/app_repositories/local/sharedPreferences_helper.dart';
import 'package:talent_force_recruiter/app/app_repositories/firebase/firebase_service.dart';
import 'package:talent_force_recruiter/app/app_repositories/firebase/default_Firebase.dart';

// 🔵 Background Handler - must be top-level
@pragma("vm:entry-point")
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print("🔵 Background Notification: ${message.notification?.title}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Register background handler FIRST
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Initialize SharedPreferences
  await sharedPreferencesHelper.init();


  // Initialize Firebase
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("✅ Firebase initialized");
  } else {
    print("ℹ️ Firebase already initialized");
  }


  // Initialize Notification Service
  await FirebaseService().init();

  // Initialize Network Connectivity
  Get.put<NetworkConnectivity>(NetworkConnectivity(), permanent: true);

  // Orientation lock
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Run App
  runApp(const MyApp());

  // Handle notification when app launched from terminated state
  final RemoteMessage? initialMessage =
  await FirebaseMessaging.instance.getInitialMessage();
}


*/
// main.dart
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:talent_force_recruiter/app/app_modules/app_application/admin_subscription_plan/admin_sub_controller.dart';

import 'app/app_modules/app_application/admin_subscription_plan/ActiveSubscriptionController.dart';
import 'app/app_repositories/firebase/default_firebase.dart';
import 'app/app_repositories/network/network_connectivity/network_connectivity.dart';
import 'app/app_repositories/local/sharedPreferences_helper.dart';
import 'app/app_repositories/firebase/firebase_service.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'my_app.dart'; // your existing app widget


/// Local Notification Plugin
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

/// Notification Channel
const AndroidNotificationChannel kDefaultChannel = AndroidNotificationChannel(
  'default_channel',
  'Default Notifications',
  description: 'This channel is used for app notifications',
  importance: Importance.max,
);

/// MUST BE TOP LEVEL
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(); // Required in BG isolate

  print("🔵 Background message received");
  print("   notification: ${message.notification?.title}");
  print("   data: ${message.data}");

  // IMPORTANT: Only show local notification for DATA-ONLY messages
  // If message has 'notification' payload, FCM already shows it automatically
  // Showing it again causes DUPLICATE notifications
  if (message.notification == null) {
    // Data-only message - need to show manually
    print("📦 Data-only message - showing local notification");
    await FirebaseService().showLocalNotificationFromBackground(message);
  } else {
    // Has notification payload - FCM already showed it
    print("✅ Notification payload present - FCM handles display");
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1️⃣ Register background handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // 2️⃣ Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseCrashlytics.instance
      .setCrashlyticsCollectionEnabled(true);


  FlutterError.onError = (FlutterErrorDetails details) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(details);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  // 3️⃣ SharedPreferences
  await sharedPreferencesHelper.init();

  // 4️⃣ Local Notifications Setup
  const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initSettings = InitializationSettings(android: androidInit);

  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      FirebaseService().handleLocalNotificationTap(response);
    },
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(kDefaultChannel);

  // 5️⃣ Initialize Firebase Service
  await FirebaseService(notifications: flutterLocalNotificationsPlugin).init();

  // 6️⃣ Register Network Connectivity (GetX)
  Get.put<NetworkConnectivity>(NetworkConnectivity(), permanent: true);

  Get.put(ActiveSubscriptionController(), permanent: true);
  Get.put(adminSubscriptionPlansController(), permanent: true);

  // 7️⃣ Lock orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // 8️⃣ Run the app
  runApp(const MyApp());

  // 9️⃣ Handle TERMINATED / BACKGROUND notification taps
  Future.delayed(const Duration(milliseconds: 300), () async {
    // TERMINATED - Store pending notification, will be processed after HomeScreen init
    RemoteMessage? initialMsg =
    await FirebaseMessaging.instance.getInitialMessage();
    if (initialMsg != null) {
      debugPrint("📌 App launched from notification (terminated state)");
      // Store notification data - will be processed after HomeScreenController._initData() completes
      FirebaseService.setPendingNotification(
        initialMsg.data,
        title: initialMsg.notification?.title,
      );
    }

    // BACKGROUND - App is already running, HomeScreen data should be ready
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("📌 Notification tapped (background state)");
      FirebaseService().handleNotificationTap(
        message.data,
        notificationTitle: message.notification?.title,
      );
    });
  });
}

