// import 'package:chefchaoun_app/Shared/Network/Local/cache_helper.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'dart:io';
//
// class NotificationsManager {
//   static late FlutterLocalNotificationsPlugin notificationPlugin;
//   static late BuildContext notificationsContext;
//
//   static void setupNotifications(BuildContext context) {
//     notificationsContext = context;
//     initializeNotifications();
//     requestPermissions();
//     getToken();
//   }
//
//   static void getToken() {
//     FirebaseMessaging.instance.getToken().then((token) async {
//       print("Firebase token: $token");
//       CacheHelper.saveData(key: 'notificationToken', value: token);
//     });
//   }
//
//   static void initializeNotifications() {
//     notificationPlugin = new FlutterLocalNotificationsPlugin();
//     var initializationSettingsAndroid = new AndroidInitializationSettings('assets/images/logo_icon.png');
//     var initializationSettings = new InitializationSettings(
//       android: initializationSettingsAndroid,
//       iOS: DarwinInitializationSettings(
//         defaultPresentSound: true,
//         defaultPresentAlert: true,
//         defaultPresentBadge: true,
//         requestAlertPermission: true,
//         requestBadgePermission: true,
//         requestSoundPermission: true,
//       ),
//     );
//     FlutterLocalNotificationsPlugin().initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: (details) {
//         onSelectNotification;
//       },
//     );
//   }
//
//   static void requestPermissions() async {
//     await [
//       Permission.notification,
//     ].request();
//
//     FirebaseMessaging.onMessage.listen((message) async {
//       _firebaseMessagingHandler(message);
//       print('in coming massege');
//     });
//
//     FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print('FirebaseMessaging.onMessageOpenedApp');
//       // When Selecting the notification while the app is opened
//     });
//   }
//
//   static Future<dynamic> onSelectNotification(String? notification) async {
//     print('onSelectNotification');
//   }
//
//   static Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {}
//
//   static Future<void> _firebaseMessagingHandler(RemoteMessage message) async {
//     print('_firebaseMessagingHandler');
//     BaseNotification notification = BaseNotification(
//       title: message.notification?.title ?? "",
//       body: message.notification?.body ?? "",
//     );
//
//     if (Platform.isAndroid == true) {
//       var androidDetails = AndroidNotificationDetails("id", "channel",
//           priority: Priority.high, importance: Importance.max, icon: "appicon");
//       await notificationPlugin.show(
//           0, notification.title, notification.body, NotificationDetails(android: androidDetails));
//     } else {
//       await notificationPlugin.show(
//         0,
//         notification.title,
//         notification.body,
//         NotificationDetails(
//           iOS: DarwinNotificationDetails(
//             presentAlert: true,
//             presentBadge: true,
//             presentSound: true,
//           ),
//         ),
//       );
//     }
//   }
// }
//
// class BaseNotification {
//   final String title;
//   final String body;
//
//   BaseNotification({required this.title, required this.body});
// }
