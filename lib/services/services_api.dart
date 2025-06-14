

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'package:online_garage_management_system/model/services_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class ServicesApi {
  static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1';

  late final Dio _dio;

  ServicesApi() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Token $token';
          debugPrint('ServicesApi: Attached token → $token');
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          debugPrint('ServicesApi: 401 Unauthorized. Token may be expired.');
        }
        return handler.next(e);
      },
    ));
  }

Future<void> createBooking(String userId, String serviceId) async {
  try {
    final response = await _dio.post(
      '/bookings',
      data: {
        'user_id': userId,
        'service_id': serviceId,
      },
    );

    if (response.statusCode == 201) {
      debugPrint('✅ Booking created successfully!');
    } else {
      throw Exception('❌ Booking failed.');
    }
  } catch (e) {
    throw Exception("Error creating booking: $e");
  }
}

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<List<ServiceModel>> fetchServices() async {
    try {
      final response = await _dio.get('/services');

      if (response.statusCode == 200) {
        final List data = response.data['services'];
        return data.map((item) => ServiceModel.fromJson(item)).toList();
      } else {
        throw Exception('Failed to fetch services. Status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final message = e.response?.data['message'] ?? e.message;
      throw Exception('Dio error fetching services: $message');
    } catch (e) {
      throw Exception('Unexpected error fetching services: $e');
    }
  }
}
