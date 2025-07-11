import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:online_garage_management_system/model/booking_model.dart';
import 'package:online_garage_management_system/services/auth_services.dart';

import 'package:shared_preferences/shared_preferences.dart';

class MyBookingsServiceApi {
  static const String _baseUrl =
      'https://online-garage-backend.onrender.com/api/v1';
  final Dio _dio;

  MyBookingsServiceApi()
    : _dio = Dio(
        BaseOptions(
          baseUrl: _baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 60),
          headers: {'Content-Type': 'application/json'},
        ),
      ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await AuthServices().getToken();
          if (token != null) {
            options.headers['Authorization'] =
                'Token $token'; // match backend style
            debugPrint('MyBookingsService: Attached token → Token $token');
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401) {
            debugPrint(
              'MyBookingsService: 401 Unauthorized. Token may be expired.',
            );
          }
          return handler.next(e);
        },
      ),
    );
  }
  Future<String?> getUserIdFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user_data');
    if (userJson != null) {
      final user = jsonDecode(userJson);
      return user['_id']; // or 'id' depending on your backend
    }
    return null;
  }

  Future<Map<String, int>> fetchBookingStats() async {
    final bookings = await fetchMyBookings();

    int total = bookings.length;
    int upcoming = bookings.where((b) => b.status == 'pending').length;

    return {'total': total, 'upcoming': upcoming};
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      // final response = await _dio.delete('/bookings/$bookingId');
      final response = await _dio.put(
        '/bookings/$bookingId',
        data: jsonEncode({'status': 'cancelled'}),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;
      } else {
        debugPrint("Failed to cancel booking. Status: ${response.statusCode}");
        return false;
      }
    } on DioException catch (e) {
      debugPrint("Dio error cancelling booking: ${e.message}");
      if (e.response != null) {
        debugPrint("Response data: ${e.response?.data}");

        // Show user-friendly error message if available
        final errorMessage =
            e.response?.data['message'] ?? 'Failed to cancel booking';
        throw Exception(errorMessage);
      }
      throw Exception("Failed to cancel booking. Please try again.");
    } catch (e) {
      debugPrint("Unexpected error cancelling booking: $e");
      throw Exception("An unexpected error occurred");
    }
  }

  Future<List<BookingModel>> fetchMyBookings() async {
    final userId = await getUserIdFromPrefs();

    if (userId == null) {
      throw Exception("User ID not found in local storage.");
    }

    try {
      final response = await _dio.get('/bookings/user/$userId');

      if (response.statusCode == 200) {
        final data = response.data;

        //  fallback: bookings (plural) or booking (singular)
        final rawBookings = data['bookings'] ?? data['booking'];

        if (rawBookings == null) {
          throw Exception("No bookings found in server response.");
        }

        // auto-handle: list or single
        final List<dynamic> bookingsList =
            rawBookings is List
                ? rawBookings
                : [rawBookings]; // wrap single object

        return bookingsList.map((e) => BookingModel.fromJson(e)).toList();
      } else {
        throw Exception(
          "Failed to fetch bookings. Status code: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      final msg = e.response?.data['message'] ?? e.message;
      throw Exception("Dio error fetching bookings: $msg");
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}
