import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentService {
  static const String _backendUrl = 'https://online-garage-backend.onrender.com/api/v1';

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _backendUrl,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<void> makePayment({
    required String bookingId,
    required String phone,
    required String method,
  }) async {
    final token = await _getToken();

    try {
      final response = await _dio.post(
        '/payments',
        data: {
          "booking_id": bookingId,
          "phone": phone,
          "method": method,
        },
        options: Options(headers: {
          'Authorization': 'Token $token',
        }),
      );

      if (response.statusCode == 201) {
        debugPrint('Payment created & processed successfully');
      } else {
        throw Exception('Payment creation failed.');
      }
    } on DioError catch (e) {
      final message = e.response?.data['message'] ?? e.message;
      throw Exception('Error from backend: $message');
    }
  }
}
