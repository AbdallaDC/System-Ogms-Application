// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class PaymentInventoryService {
//   static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1/';

//   final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: _baseUrl,
//       headers: {'Content-Type': 'application/json'},
//     ),
//   );

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString('auth_token');
//   }

//   Future<void> makeInventoryPayment({
//     required String inventoryId,
//     required int quantity,
//     required double totalAmount,
//     required String phone,
//   }) async {
//     final token = await _getToken();

//     try {
//       final response = await _dio.post(
//         'payments/inventory/',
//         data: {
//           "inventory_id": inventoryId,
//           "quantity": quantity,
//           "total_amount": totalAmount,
//           "phone": phone,
//         },
//         options: Options(headers: {
//           'Authorization': 'Token $token',
//         }),
//       );

//       if (response.statusCode == 201 || response.statusCode == 200) {
//         debugPrint('Inventory payment processed successfully');
//       } else {
//         throw Exception('Inventory payment failed with status ${response.statusCode}');
//       }
//     } on DioError catch (e) {
//       final message = e.response?.data['message'] ?? e.message;
//       throw Exception('Error from backend: $message');
//     }
//   }
// }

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
