import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:online_garage_management_system/model/notification_model.dart';

class NotificationServices {
  static const String _baseUrl =
      'https://online-garage-backend.onrender.com/api/v1';

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    if (token == null) {
      throw Exception('No authentication token found');
    }
    return token;
  }

  Future<List<NotificationModel>> fetchUserNotifications() async {
    final token = await _getToken();
    try {
      final response = await _dio.get(
        '/notifications/',
        options: Options(headers: {'Authorization': 'Token $token'}),
      );

      debugPrint('Notifications Response: ${response.data}');

      if (response.statusCode == 200) {
        final List data = response.data['notifications'];
        return data.map((e) => NotificationModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load notifications: ${response.statusCode}');
      }
    } on DioError catch (e) {
      debugPrint('Notification fetch error: ${e.toString()}');
      debugPrint('Error Response: ${e.response?.data}');
      throw Exception('Error: ${e.response?.data['message'] ?? e.message}');
    }
  }

  Future<void> markAllAsRead() async {
    final token = await _getToken();
    try {
      await _dio.put(
        '/notifications/mark-all-as-read',
        options: Options(headers: {'Authorization': 'Token $token'}),
      );
      debugPrint('All notifications marked as read.');
    } catch (e) {
      debugPrint('Error marking all as read: $e');
      rethrow;
    }
  }

  Future<void> deleteAllNotifications() async {
    final token = await _getToken();
    try {
      await _dio.delete(
        '/notifications/clear-all',
        options: Options(headers: {'Authorization': 'Token $token'}),
      );
      debugPrint('All notifications deleted.');
    } catch (e) {
      debugPrint('Error deleting all notifications: $e');
      rethrow;
    }
  }
}
