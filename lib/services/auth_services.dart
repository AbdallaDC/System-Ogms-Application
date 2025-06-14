
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1/auth/';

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
      )
    );

    // Add interceptor for automatic token injection
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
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
    ));
  }

  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String phone,
    required String address,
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
        return {
          'success': true,
          'token': newToken,
        };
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