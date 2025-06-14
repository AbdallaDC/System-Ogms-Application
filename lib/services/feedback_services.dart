import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FeedbackService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://online-garage-backend.onrender.com/api/v1',
    headers: {'Content-Type': 'application/json'},
  ));

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }
  
Future<bool> feedbackExists(String bookingId) async {
  final token = await _getToken(); // from your auth service
  try {
    final response = await _dio.get(
      '/feedback/booking/$bookingId',
      options: Options(headers: {
        'Authorization': 'Token $token',
      }),
    );
    return response.data['feedback'] != null;
  } catch (e) {
    return false;
  }
}

  Future<void> submitFeedback({
    required String bookingId,
    required int rating,
    required String comment,
  }) async {
    final token = await _getToken();

    final payload = {
      "booking_id": bookingId,
      "rating": rating,
      "comment": comment,
    };

    try {
      final response = await _dio.post(
        '/feedback',
        data: payload,
        options: Options(headers: {
          'Authorization': 'Token $token',
        }),
      );

      if (response.statusCode != 201) {
        throw Exception('Failed to submit feedback');
      }
    } on DioError catch (e) {
      final msg = e.response?.data['message'] ?? e.message;
      throw Exception('Feedback error: $msg');
    }
  }
}
