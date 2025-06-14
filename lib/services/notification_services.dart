// import 'package:dio/dio.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class NotificationService {
//   static final NotificationService _instance = NotificationService._internal();
//   factory NotificationService() => _instance;
//   NotificationService._internal();

//   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: 'https://online-garage-backend.onrender.com/api/v1',
//       headers: {'Content-Type': 'application/json'},
//     ),
//   );

//   Future<void> initialize() async {
//     const AndroidInitializationSettings androidInit =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const InitializationSettings settings = InitializationSettings(
//       android: androidInit,
//     );

//     await flutterLocalNotificationsPlugin.initialize(settings);
//   }

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('auth_token');
//   }

//   Future<String?> _getUserId() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('user_id');
//   }

//   Future<void> fetchAndShowNotifications() async {
//     final token = await _getToken();
//     final userId = await _getUserId();
//     if (token == null || userId == null) return;

//     try {
//       final response = await _dio.get(
//         '/notifications',
//         queryParameters: {'user_id': userId},
//         options: Options(headers: {'Authorization': 'Token $token'}),
//       );

//       final notifications = response.data['notifications'] ?? [];

//       for (var notif in notifications) {
//         if (notif['seen'] == false) {
//           await _showLocalNotification(
//             title: notif['title'],
//             body: notif['message'],
//           );

//           // Optionally: mark as seen
//           await _dio.patch(
//             '/notifications/${notif['_id']}',
//             data: {'seen': true},
//             options: Options(headers: {'Authorization': 'Token $token'}),
//           );
//         }
//       }
//     } catch (e) {
//       print('Failed to fetch notifications: $e');
//     }
//   }

//   Future<void> _showLocalNotification({
//     required String title,
//     required String body,
//   }) async {
//     const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
//       'garage_channel',
//       'Garage Notifications',
//       importance: Importance.high,
//       priority: Priority.high,
//     );

//     const NotificationDetails platformDetails = NotificationDetails(
//       android: androidDetails,
//     );

//     await flutterLocalNotificationsPlugin.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000,
//       title,
//       body,
//       platformDetails,
//     );
//   }
// }
