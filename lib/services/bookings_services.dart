import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:online_garage_management_system/model/booking_model.dart';

class MyBookingsService {
  final Dio _dio = Dio();
  final storage = const FlutterSecureStorage();

  Future<List<BookingModel>> fetchMyBookings() async {
    try {
      final token = await storage.read(key: 'token');
      if (token == null) throw Exception("Token not found");

      final response = await _dio.get(
        'https://online-garage-backend.onrender.com/api/v1/bookings',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['bookings'];
        return data.map((e) => BookingModel.fromJson(e)).toList(); // 💥 important line
      } else {
        throw Exception("Failed to fetch bookings");
      }
    } catch (e) {
      throw Exception("Error fetching bookings: $e");
    }
  }
}
