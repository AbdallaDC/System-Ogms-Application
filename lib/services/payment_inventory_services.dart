

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InventoryPaymentService {
  static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1';

  final Dio _dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    headers: {'Content-Type': 'application/json'},
  ));

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<void> payForInventory({
    required String inventoryId,
    required String phone,
    required String method,
    required int quantity,
  }) async {
    final token = await _getToken();

    try {
      final response = await _dio.post(
        '/payments/inventory',
        data: {
          "inventory_id": inventoryId,
          "phone": phone,
          "method": method,
          "quantity": quantity,
        },
        options: Options(headers: {
          'Authorization': 'Token $token',
        }),
      );

      if (response.statusCode == 201) {
        print('Inventory payment successful');
      } else {
        throw Exception('Inventory payment failed');
      }
    } on DioError catch (e) {
      final msg = e.response?.data['message'] ?? e.message;
      throw Exception('Error from backend: $msg');
    }
  }
}
