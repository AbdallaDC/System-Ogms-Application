
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:online_garage_management_system/model/assign_model.dart';

class AssignWorkService {
  static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1';
  final Dio _dio;

  AssignWorkService()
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
            options.headers['Authorization'] = 'Token $token';
            debugPrint('AssignWorkService: Attached token → Token $token');
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          debugPrint('AssignWorkService Error: ${e.message}');
          if (e.response?.statusCode == 401) {
            debugPrint('AssignWorkService: 401 Unauthorized.');
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<String?> getUserIdFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user_data');
      if (userJson != null) {
        final user = jsonDecode(userJson);
        return user['_id']?.toString();
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user ID from prefs: $e');
      return null;
    }
  }

  Future<List<AssignModel>> fetchMyAssignedWorks() async {
    final userId = await getUserIdFromPrefs();
    if (userId == null) {
      throw Exception("User ID not found in local storage.");
    }

    try {
      debugPrint("Fetching assigned works for user: $userId");
      final response = await _dio.get('/assigns/user/$userId');

      if (response.statusCode == 200) {
        final data = response.data;
        debugPrint('API response: ${data.toString()}');

        if (data['assign'] == null) {
          return [];
        }

        if (data['assign'] is! List) {
          throw Exception("Expected List but got ${data['assign'].runtimeType}");
        }

        return (data['assign'] as List).map<AssignModel>((e) {
          try {
            return AssignModel.fromJson(e is Map<String, dynamic> ? e : {});
          } catch (e) {
            debugPrint('Error parsing assign item: $e');
            return AssignModel(
              id: '',
              assignId: '',
              status: 'error',
              createdAt: '',
              usedInventory: [],
              transferHistory: [],
            );
          }
        }).toList();
      } else {
        throw Exception(
          "Failed to fetch assigned works. Status code: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      debugPrint('Dio error: ${e.response?.data ?? e.message}');
      throw Exception("Failed to fetch assigned works: ${e.message}");
    } catch (e) {
      debugPrint('Unexpected error: $e');
      throw Exception("Unexpected error: $e");
    }
  }

  Future<bool> updateAssignWorkStatus(String assignId, String newStatus) async {
    try {
      final response = await _dio.patch(
        '/assigns/$assignId/status',
        data: {'status': newStatus},
      );

      if (response.statusCode == 200) {
        debugPrint("Status updated successfully for assign: $assignId");
        return true;
      } else {
        throw Exception(
          "Failed to update status. Code: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      debugPrint('Dio error updating status: ${e.response?.data ?? e.message}');
      throw Exception("Failed to update status: ${e.message}");
    } catch (e) {
      debugPrint('Unexpected error updating status: $e');
      throw Exception("Unexpected error: $e");
    }
  }
}