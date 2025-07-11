import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static const String _baseUrl =
      'https://online-garage-backend.onrender.com/api/v1/auth/';

  //static const String _baseUrl = 'http://localhost:8800/api/v1/auth/';
  Dio get dio => _dio;
  late final Dio _dio;

  AuthServices() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // Add interceptor for automatic token injection
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Token $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          // Handle 401 unauthorized errors
          if (e.response?.statusCode == 401) {
            // You could add token refresh logic here if needed
            debugPrint('Unauthorized access - token may be invalid');
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String phone,
    required String address,
    required String license,
    required String vehicle,
    required String password,
    
  }) async {
    try {
      final response = await _dio.post(
        '/register',
        data: {
          'name': name,
          'email': email,
          'role': 'customer',
          'phone': phone,
          'address': address,
          'license_palate': license,
          'vehicle_name': vehicle,
          'password': password,
        },
      );

      if (response.statusCode == 201) {
        debugPrint('Registration successful');
        return {
          'success': true,
          'message': 'Registration successful',
          'data': response.data,
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Registration failed',
        'error': response.data,
      };
    } on DioException catch (e) {
      debugPrint('Registration error: ${e.message}');
      return {
        'success': false,
        'message': _getErrorMessage(e, 'Registration failed'),
        'error': e.response?.data,
      };
    } catch (e) {
      debugPrint('Unexpected registration error: $e');
      return {
        'success': false,
        'message': 'An unexpected error occurred',
        'error': e.toString(),
      };
    }
  }

  Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final token = data['token'];
        final user = data['user'];

        await _saveAuthData(token, user);

        final assignId = data['assign_id'];
        if (assignId != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('assign_id', assignId);
          debugPrint('Assign ID saved: $assignId');
          debugPrint('Login response data: $data');

        }

        debugPrint('Login successful');
        return {
          'success': true,
          'message': 'Login successful',
          'token': token,
          'user': user,
        };
      }
      return {
        'success': false,
        'message': response.data['message'] ?? 'Login failed',
        'error': response.data,
      };
    } on DioException catch (e) {
      debugPrint('Login error: ${e.message}');
      return {
        'success': false,
        'message': _getErrorMessage(e, 'Login failed'),
        'error': e.response?.data,
      };
    } catch (e) {
      debugPrint('Unexpected login error: $e');
      return {
        'success': false,
        'message': 'An unexpected error occurred',
        'error': e.toString(),
      };
    }
  }

  
Future<String?> _fetchAssignId(String userId, String bookingId) async {
  try {
    final res = await _dio.post(
      '/assigns/check',
      data: {
        'user_id': userId,
        'booking_id': bookingId,
      },
    );

    if (res.statusCode == 200 && res.data['assign'] != null) {
      return res.data['assign']['_id'];
    }

    return null;
  } catch (e) {
    debugPrint('❌ Failed to fetch assign_id: $e');
    return null;
  }
}

Future<String?> checkAssignId(String userId, String bookingId) async {
  try {
    final response = await _dio.post(
      '/assigns/check',
      data: {
        'user_id': userId,
        'booking_id': bookingId,
      },
    );

    if (response.statusCode == 200 && response.data['assign'] != null) {
      final assignId = response.data['assign']['_id'];
      debugPrint('✅ Found assignId: $assignId');
      return assignId;
    }
    return null;
  } catch (e) {
    debugPrint('❌ Failed to fetch assign ID: $e');
    return null;
  }
}

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_data');
      debugPrint('User logged out successfully');
    } catch (e) {
      debugPrint('Error during logout: $e');
      rethrow;
    }
  }

  Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.containsKey('auth_token') &&
          prefs.getString('auth_token')!.isNotEmpty;
    } catch (e) {
      debugPrint('Error checking login status: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>> refreshToken() async {
    try {
      final userData = await getUserData();
      if (userData == null || userData['email'] == null) {
        throw Exception('No user data available for refresh');
      }

      // In a real app, you would call your refresh token endpoint
      // This is just a placeholder - implement your actual refresh logic
      final response = await _dio.post(
        '/refresh-token',
        data: {
          'email': userData['email'],
          'refreshToken': await getRefreshToken(),
        },
      );

      if (response.statusCode == 200) {
        final newToken = response.data['token'];
        await _saveAuthData(newToken, userData);
        return {'success': true, 'token': newToken};
      }
      throw Exception('Failed to refresh token');
    } catch (e) {
      debugPrint('Token refresh error: $e');
      return {
        'success': false,
        'message': 'Failed to refresh token. Please login again.',
      };
    }
  }

  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('refresh_token');
  }

  Future<String?> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('auth_token');
    } catch (e) {
      debugPrint('Error getting token: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString('user_data');
      if (userData != null) {
        return jsonDecode(userData) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user data: $e');
      return null;
    }
  }

  Future<void> updateUserData(Map<String, dynamic> userData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_data', jsonEncode(userData));
      debugPrint('User data updated successfully');
    } catch (e) {
      debugPrint('Error updating user data: $e');
      rethrow;
    }
  }

  // Helper methods
  Future<void> _saveAuthData(String token, dynamic user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setString('user_data', jsonEncode(user));
  }

  String _getErrorMessage(DioException e, String defaultMessage) {
    if (e.response?.data is Map && e.response?.data['message'] != null) {
      return e.response?.data['message'];
    }
    return e.message ?? defaultMessage;
  }
  //change password method 
Future<Map<String, dynamic>> changePassword({
  required String currentPassword,
  required String newPassword,
  required String confirmPassword,
}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    if (token == null) {
      return {
        'success': false,
        'message': 'Token not found. Please log in again.',
      };
    }

    final response = await _dio.post(
      '/change-password',
      data: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      },
      options: Options(headers: {
        'Authorization': 'Token $token', 
      }),
    );

    return response.data;
  } on DioException catch (e) {
    return {
      'success': false,
      'message': e.response?.data['message'] ?? 'Something went wrong',
    };
  }
}

Future<Map<String, dynamic>> updateUserProfile({
  required String userId,
  required String name,
  required String email,
  required String phone,
  required String address,
  required String license,
  required String vehicleName,
  String? password,
}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    if (token == null) {
      return {
        'success': false,
        'message': 'Token not found. Please log in again.',
      };
    }

    final Map<String, dynamic> data = {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'license_palate': license,  // Note: matches your registration field name
      'vehicle_name': vehicleName,
    };

    if (password != null && password.isNotEmpty) {
      data['password'] = password;
    }

    // Create a temporary Dio instance with the correct base URL
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://online-garage-backend.onrender.com/api/v1',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Token $token',
        },
      ),
    );

    final response = await dio.put(
      '/users/$userId',
      data: data,
    );

    debugPrint('Update response: ${response.data}');

    return {
      'success': true,
      'message': 'Profile updated successfully',
      'data': response.data,
    };
  } on DioException catch (e) {
    debugPrint('Update error: ${e.response?.data}');
    return {
      'success': false,
      'message': e.response?.data['message'] ?? 'Update failed. Please try again.',
      'error': e.response?.data,
    };
  }
}

  // Clear all auth data (for testing/debugging)
  Future<void> clearAllAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_data');
      debugPrint('All auth data cleared');
    } catch (e) {
      debugPrint('Error clearing auth data: $e');
      rethrow;
    }
  }
}