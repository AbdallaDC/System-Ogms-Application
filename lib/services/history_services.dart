
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:online_garage_management_system/model/payment_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HistoryServices {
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

  Future<List<PaymentModel>> fetchUserHistory() async {
    final token = await _getToken();
    try {
      final response = await _dio.get(
        '/payments/user/transactions',
        options: Options(headers: {'Authorization': 'Token $token'}),
      );

      debugPrint('Response data: ${response.data}'); // Add this line

      if (response.statusCode == 200) {
        final List data = response.data['transactions'];
        return data.map((e) => PaymentModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load history: ${response.statusCode}');
      }
    } on DioError catch (e) {
      debugPrint('Full error: ${e.toString()}');
      debugPrint('Response: ${e.response?.data}');
      throw Exception('Error: ${e.response?.data['message'] ?? e.message}');
    }
  }
}
