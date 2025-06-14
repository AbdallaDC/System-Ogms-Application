

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InventoryServices {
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
    if (token == null) throw Exception('No authentication token found');
    return token;
  }

  Future<List<Map<String, dynamic>>> fetchInventoryItems() async {
    final token = await _getToken();

    try {
      final response = await _dio.get(
        '/inventory',
        options: Options(headers: {'Authorization': 'Token $token'}),
      );

      debugPrint('📦 Inventory Response: ${response.data}');

      final responseBody = response.data;

      if (response.statusCode == 200 &&
          responseBody is Map<String, dynamic> &&
          responseBody.containsKey('items')) {
        final items = responseBody['items'];
        if (items is List) {
          return List<Map<String, dynamic>>.from(items);
        } else {
          throw Exception('Expected items to be a list');
        }
      } else {
        throw Exception('Unexpected inventory data format');
      }
    } on DioError catch (e) {
      debugPrint('Inventory fetch error: ${e.response?.data}');
      throw Exception('Error: ${e.response?.data['message'] ?? e.message}');
    }
  }
}
