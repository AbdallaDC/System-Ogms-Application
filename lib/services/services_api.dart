// // import 'package:dio/dio.dart';
// // import 'package:flutter/material.dart';
// // import 'package:online_garage_management_system/services/auth_services.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// // class MyServicesService {
// //   final Dio _dio;
// //   final AuthServices _authService;

// //   MyServicesService({required AuthServices authService})
// //       : _dio = Dio(BaseOptions(
// //           baseUrl: 'https://online-garage-backend.onrender.com/api/v1',
// //           connectTimeout: const Duration(seconds: 30),
// //           receiveTimeout: const Duration(seconds: 30),
// //         )),
// //         _authService = authService {
// //    _dio.interceptors.add(InterceptorsWrapper(
// //   onError: (DioException e, handler) async {
// //     if (e.response?.statusCode == 401) {
// //       try {
// //         debugPrint('Attempting token refresh...');
// //         final newToken = await _authService.refreshToken();
        
// //         if (newToken != null) {
// //           debugPrint('Token refresh successful');
// //           e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
// //           return handler.resolve(await _dio.request(e.requestOptions.path));
// //         } else {
// //           debugPrint('Token refresh failed - redirecting to login');
// //           // Add navigation to login screen here if needed
// //           return handler.reject(e);
// //         }
// //       } catch (refreshError) {
// //         debugPrint('Token refresh error: $refreshError');
// //         return handler.reject(e);
// //       }
// //     } else if (e.response?.statusCode == 404) {
// //       debugPrint('404 Error - Endpoint not found');
// //       // Handle 404 specifically if needed
// //       return handler.reject(e);
// //     }
// //     return handler.next(e);
// //   },
// // ));
// //   }

// //   Future<String?> refreshToken() async {
// //   try {
// //     final prefs = await SharedPreferences.getInstance();
// //     final refreshToken = prefs.getString('refresh_token');
    
// //     if (refreshToken == null) {
// //       debugPrint('No refresh token available');
// //       return null;
// //     }

// //     debugPrint('Attempting token refresh with refresh token: $refreshToken');
    
// //     final response = await Dio().post(
// //       'https://online-garage-backend.onrender.com/api/v1/auth/refresh-token',
// //       options: Options(headers: {
// //         'Content-Type': 'application/json',
// //         'Authorization': 'Bearer $refreshToken',
// //       }),
// //     );

// //     debugPrint('Refresh token response: ${response.statusCode}');
// //     debugPrint('Response data: ${response.data}');

// //     if (response.statusCode == 200) {
// //       final newToken = response.data['access_token'];
// //       await prefs.setString('auth_token', newToken);
// //       return newToken;
// //     }
// //     return null;
// //   } on DioException catch (e) {
// //     debugPrint('Token refresh failed: ${e.message}');
// //     debugPrint('Error type: ${e.type}');
// //     debugPrint('Response: ${e.response?.data}');
// //     return null;
// //   } catch (e) {
// //     debugPrint('Unexpected error during token refresh: $e');
// //     return null;
// //   }
// // }

// //   Future<List<dynamic>> fetchMyServices() async {
// //     try {
// //       final response = await _dio.get('/services');
// //       return response.data['services'] ?? [];
// //     } on DioException catch (e) {
// //       throw Exception('Failed to fetch services: ${e.message}');
// //     }
// //   }
// // }



// // import 'dart:convert';
// // import 'package:http/http.dart' as http;
// // import 'package:online_garage_management_system/model/services_model.dart';


// // class ServiceApi {
// //  final String baseUrl = 'https://online-garage-backend.onrender.com/api/v1/services';

// //   Future<List<ServiceModel>> fetchServices() async {
// //     final response = await http.get(Uri.parse(baseUrl));

// //     if (response.statusCode == 200) {
// //       final List<dynamic> data = json.decode(response.body);
// //       return data.map((item) => ServiceModel.fromJson(item)).toList();
// //     } else {
// //       throw Exception('Failed to load services');
// //     }
// //   }
// // }
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:online_garage_management_system/model/services_model.dart';

// class ServiceApi {
//   final String baseUrl = 'https://online-garage-backend.onrender.com/api/v1/services';
//   final storage = FlutterSecureStorage();

//   Future<List<ServiceModel>> fetchServices() async {
//     final token = await storage.read(key: 'token');

//     final response = await http.get(
//       Uri.parse(baseUrl),
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//     );

//     if (response.statusCode == 200) {
//       final decoded = json.decode(response.body);
//       final List<dynamic> serviceList = decoded['services'];
//       return serviceList.map((item) => ServiceModel.fromJson(item)).toList();
//     } else {
//       print("❌ Status: ${response.statusCode}");
//       print("❌ Body: ${response.body}");
//       throw Exception('Failed to load services');
//     }
//   }
// }


// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:online_garage_management_system/model/services_model.dart';

// class ServiceApi {
//   static const String baseUrl = 'https://online-garage-backend.onrender.com/api/v1/services';
//   final _storage = const FlutterSecureStorage();

//   Future<List<ServiceModel>> fetchServices() async {
//     try {
//       final token = await _storage.read(key: 'token');
      
//       if (token == null || token.isEmpty) {
//         throw Exception('Authentication token not found');
//       }

//       final response = await http.get(
//         Uri.parse(baseUrl),
//         headers: {
//           'Authorization': 'Bearer $token',
//           'Content-Type': 'application/json',
//         },
//       ).timeout(const Duration(seconds: 10));

//       if (response.statusCode == 200) {
//         final decoded = json.decode(response.body);
        
//         if (decoded['services'] is List) {
//           return (decoded['services'] as List)
//               .map((item) => ServiceModel.fromJson(item))
//               .toList();
//         } else {
//           throw Exception('Invalid services data format');
//         }
//       } else {
//         throw _handleErrorResponse(response);
//       }
//     } catch (e) {
//       print('ServiceApi Error: $e');
//       rethrow;
//     }
//   }

//   Exception _handleErrorResponse(http.Response response) {
//     try {
//       final error = json.decode(response.body);
//       final message = error['message'] ?? 'Failed to load services';
//       return Exception('$message (Status: ${response.statusCode})');
//     } catch (_) {
//       return Exception('Failed to load services (Status: ${response.statusCode})');
//     }
//   }
// }


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:online_garage_management_system/model/services_model.dart';

class ServiceApi {
  static const String baseUrl = 'https://online-garage-backend.onrender.com/api/v1/services';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// Fetches list of services from the API with bearer token
  Future<List<ServiceModel>> fetchServices({
    int page = 1,
    int limit = 10,
    String? search,
  }) async {
    try {
      final token = await _storage.read(key: 'token');

      if (token == null || token.isEmpty) {
        throw Exception('Authentication token not found');
      }

      // Build the full URL with query parameters
      final uri = Uri.parse(baseUrl).replace(queryParameters: {
        'page': '$page',
        'limit': '$limit',
        if (search != null && search.isNotEmpty) 'search': search,
      });

      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded['services'] is List) {
          return (decoded['services'] as List)
              .map((item) => ServiceModel.fromJson(item))
              .toList();
        } else {
          throw Exception('Invalid data format: services not a List');
        }
      } else {
        throw _handleErrorResponse(response);
      }
    } catch (e) {
      print('❌ ServiceApi Error: $e');
      rethrow;
    }
  }

  /// Parses server errors and formats message
  Exception _handleErrorResponse(http.Response response) {
    try {
      final error = json.decode(response.body);
      final message = error['message'] ?? 'Failed to load services';
      return Exception('$message (Status: ${response.statusCode})');
    } catch (_) {
      return Exception('Failed to load services (Status: ${response.statusCode})');
    }
  }
}
