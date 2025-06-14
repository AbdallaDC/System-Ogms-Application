

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:online_garage_management_system/model/vehicle_model.dart';
import 'package:online_garage_management_system/services/auth_services.dart';

import 'package:shared_preferences/shared_preferences.dart';


class MyVehiclesService {
  static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1';
  final Dio _dio;

  MyVehiclesService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: _baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 60),
            headers: {'Content-Type': 'application/json'},
          ),
        ) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await AuthServices().getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Token $token';
          debugPrint('MyVehiclesService: Attached token → Token $token');
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          debugPrint('MyVehiclesService: Unauthorized. Session may have expired.');
        }
        return handler.next(e);
      },
    ));
  }

  Future<List<VehicleModel>> fetchMyVehicles() async {
    try {
     final response = await _dio.get('/vehicles'); 


      if (response.statusCode == 200) {
        final List vehicles = response.data is List
            ? response.data
            : response.data['vehicles'] ?? [];
        return vehicles.map((v) => VehicleModel.fromJson(v)).toList();
      } else {
        throw Exception('Failed to load vehicles. Code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.response?.data['message'] ?? e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

 Future<Map<String, dynamic>> createVehicle({
  required String make,
  required String model,
  required int year,
}) async {
  try {
    final response = await _dio.post(
      '/vehicles',
      data: {
        'make': make,
        'model': model,
        'year': year,
      },
    );

    if (response.statusCode == 201) {
      return {
        'success': true,
        'message': 'Vehicle added successfully',
        'data': VehicleModel.fromJson(response.data),
      };
    }

    return {
      'success': false,
      'message': response.data['message'] ?? 'Failed to add vehicle',
    };
  } on DioException catch (e) {
    return {
      'success': false,
      'message': e.response?.data['message'] ?? 'Network error',
    };
  } catch (e) {
    return {
      'success': false,
      'message': 'Unexpected error occurred',
    };
  }
}


}
