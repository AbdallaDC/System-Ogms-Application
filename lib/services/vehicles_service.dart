
// // import 'dart:convert';

// // import 'package:dio/dio.dart';
// // import 'package:flutter/material.dart';
// // import 'package:online_garage_management_system/services/auth_services.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:online_garage_management_system/model/vehicle_model.dart';

// // class MyVehiclesService {
// //   static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1/vehicles';
// //   final Dio _dio;
// //   final AuthServices _authService;

// //   MyVehiclesService({required AuthServices authService})
// //       : _dio = Dio(
// //           BaseOptions(
// //             baseUrl: _baseUrl,
// //             connectTimeout: const Duration(seconds: 30),
// //             receiveTimeout: const Duration(seconds: 60),
// //             headers: {'Content-Type': 'application/json'},
// //           ),
// //         ),
// //         _authService = authService {
// //     _dio.interceptors.add(InterceptorsWrapper(
// //       onRequest: (options, handler) async {
// //         final token = await _authService.getToken();
// //         if (token != null) {
// //           options.headers['Authorization'] = 'Bearer $token';
// //         }
// //         return handler.next(options);
// //       },
// //       onError: (DioException e, handler) async {
// //         // Handle 401 unauthorized errors
// //         if (e.response?.statusCode == 401) {
// //           debugPrint('[Interceptor] Token expired, attempting refresh...');
// //           try {
// //             // Attempt to refresh token
// //             final newToken = await _refreshToken();
// //             if (newToken != null) {
// //               // Update the request header with new token
// //               e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
              
// //               // Create a new request with the updated token
// //               final opts = Options(
// //                 method: e.requestOptions.method,
// //                 headers: e.requestOptions.headers,
// //               );
              
// //               // Repeat the request with new token
// //               final response = await _dio.request(
// //                 e.requestOptions.path,
// //                 options: opts,
// //                 data: e.requestOptions.data,
// //                 queryParameters: e.requestOptions.queryParameters,
// //               );
// //               return handler.resolve(response);
// //             }
// //           } catch (refreshError) {
// //             debugPrint('token refresh failed: $refreshError');
// //             return handler.reject(e);
// //           }
// //         }
// //         return handler.next(e);
// //       },
// //     ));
// //   }

// //   Future<String?> _refreshToken() async {
// //     try {
// //       debugPrint('Attempting token refresh...');
// //       final userData = await _authService.getUserData();
// //       if (userData != null && userData['email'] != null) {
// //         // In a real app, you would call your refresh token endpoint here
// //         // For now, we'll just simulate a new login
// //         final result = await _authService.loginUser(
// //           email: userData['email'],
// //           password: 'user-password-would-be-needed-here',
// //         );
        
// //         if (result['success'] == true) {
// //           return result['token'];
// //         }
// //       }
// //       return null;
// //     } catch (e) {
// //       debugPrint('Token refresh error: $e');
// //       return null;
// //     }
// //   }

// //     Future<List<VehicleModel>> fetchMyVehicles() async {
// //     try {
// //       debugPrint('🔍 [fetchMyVehicles] Auth Debug Report:');
// //       final token = await _authService.getToken();
// //       debugPrint('➡️ Token Exists: ${token != null}');
// //       if (token != null) {
// //         debugPrint('➡️ Token Value: $token');
// //       }

// //       final userData = await _authService.getUserData();
// //       debugPrint('➡️ User Data Exists: ${userData != null}');
// //       if (userData != null) {
// //         debugPrint('➡️ User ID: ${jsonEncode(userData)}');
// //       }

// //       final response = await _dio.get('/my');
      
// //       if (response.statusCode == 200) {
// //         final List vehicles = response.data['vehicles'] ?? [];
// //         return vehicles.map((v) => VehicleModel.fromJson(v)).toList();
// //       } 
// //       throw Exception('Failed to load vehicles: ${response.statusCode}');
// //     } on DioException catch (e) {
// //       if (e.response?.statusCode == 401) {
// //         debugPrint('🔴 Unauthorized access - attempting token refresh...');
// //         final refreshResult = await _authService.refreshToken();
        
// //         if (refreshResult['success'] == true) {
// //           debugPrint('🟢 Token refreshed successfully, retrying request...');
// //           return await fetchMyVehicles(); // Retry with new token
// //         }
        
// //         debugPrint('🔴 Token refresh failed - requiring new login');
// //         throw Exception('Session expired. Please login again');
// //       }
// //       debugPrint('Dio error fetching vehicles: ${e.message}');
// //       throw Exception('Network error: ${e.message}');
// //     } catch (e) {
// //       debugPrint('Error fetching vehicles: $e');
// //       print()
// //       throw Exception('Failed to fetch vehicles: ${e.toString()}');
// //     }
// //   }

// //   Future<Map<String, dynamic>> createVehicle({
// //     required String make,
// //     required String model,
// //     required int year,
// //   }) async {
// //     try {
// //       final userData = await _authService.getUserData();
// //       if (userData == null || userData['_id'] == null) {
// //         throw Exception('User not authenticated');
// //       }

// //       final response = await _dio.post(
// //         '',
// //         data: {
// //           'owner': userData['_id'],
// //           'make': make,
// //           'model': model,
// //           'year': year,
// //         },
// //       );

// //       if (response.statusCode == 201) {
// //         return {
// //           'success': true,
// //           'message': 'Vehicle added successfully',
// //           'data': VehicleModel.fromJson(response.data),
// //         };
// //       }
// //       return {
// //         'success': false,
// //         'message': response.data['message'] ?? 'Failed to add vehicle',
// //       };
// //     } on DioException catch (e) {
// //       return {
// //         'success': false,
// //         'message': e.response?.data['message'] ?? 'Network error occurred',
// //       };
// //     } catch (e) {
// //       return {
// //         'success': false,
// //         'message': 'An unexpected error occurred',
// //       };
// //     }
// //   }
// // }

// import 'dart:convert';

// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:online_garage_management_system/services/auth_services.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:online_garage_management_system/model/vehicle_model.dart';

// class MyVehiclesService {
//   static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1/vehicles';
//   final Dio _dio;
//   final AuthServices _authService;

//   MyVehiclesService({required AuthServices authService})
//       : _dio = Dio(
//           BaseOptions(
//             baseUrl: _baseUrl,
//             connectTimeout: const Duration(seconds: 30),
//             receiveTimeout: const Duration(seconds: 60),
//             headers: {'Content-Type': 'application/json'},
//           ),
//         ),
//         _authService = authService {
//     // Add logging interceptor
//     _dio.interceptors.add(LogInterceptor(
//       request: true,
//       requestHeader: true,
//       requestBody: true,
//       responseHeader: true,
//       responseBody: true,
//       error: true,
//     ));

//     _dio.interceptors.add(InterceptorsWrapper(
//       onRequest: (options, handler) async {
//         debugPrint('🌐 [Interceptor] Preparing request to ${options.path}');
//         final token = await _authService.getToken();
//         if (token != null) {
//           options.headers['Authorization'] = 'Bearer $token';
//           debugPrint('🔑 Token attached to request');
//         } else {
//           debugPrint('⚠️ No token available for request');
//         }
//         return handler.next(options);
//       },
//       onError: (DioException e, handler) async {
//         debugPrint('🔥 [Interceptor] Error occurred: ${e.message}');
//         debugPrint('🔥 Status code: ${e.response?.statusCode}');
//         debugPrint('🔥 Response data: ${e.response?.data}');

//         // Handle 401 unauthorized errors
//         if (e.response?.statusCode == 401) {
//           debugPrint('[Interceptor] Token expired, attempting refresh...');
//           try {
//             // Attempt to refresh token
//             final newToken = await _refreshToken();
//             if (newToken != null) {
//               debugPrint('🔄 Token refreshed successfully');
//               // Update the request header with new token
//               e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
              
//               // Create a new request with the updated token
//               final opts = Options(
//                 method: e.requestOptions.method,
//                 headers: e.requestOptions.headers,
//               );
              
//               debugPrint('🔄 Retrying original request with new token');
//               // Repeat the request with new token
//               final response = await _dio.request(
//                 e.requestOptions.path,
//                 options: opts,
//                 data: e.requestOptions.data,
//                 queryParameters: e.requestOptions.queryParameters,
//               );
//               return handler.resolve(response);
//             }
//           } catch (refreshError) {
//             debugPrint('❌ Token refresh failed: $refreshError');
//             return handler.reject(e);
//           }
//         }
//         return handler.next(e);
//       },
//     ));
//   }

//   Future<String?> _refreshToken() async {
//     try {
//       debugPrint('🔄 Attempting token refresh...');
//       final userData = await _authService.getUserData();
//       if (userData != null && userData['email'] != null) {
//         debugPrint('📧 Using email ${userData['email']} for token refresh');
        
//         final result = await _authService.loginUser(
//           email: userData['email'],
//           password: 'user-password-would-be-needed-here',
//         );
        
//         if (result['success'] == true) {
//           debugPrint('✅ Token refresh successful');
//           return result['token'];
//         } else {
//           debugPrint('❌ Token refresh failed: ${result['message']}');
//         }
//       } else {
//         debugPrint('❌ No user data available for token refresh');
//       }
//       return null;
//     } catch (e) {
//       debugPrint('💥 Token refresh error: $e');
//       return null;
//     }
//   }


// Future<List<VehicleModel>> fetchMyVehicles() async {
//   try {
//     debugPrint('🔍 [fetchMyVehicles] Starting vehicle fetch...');
    
//     final isAuthenticated = await _authService.isLoggedIn();
//     if (!isAuthenticated) {
//       throw Exception('User not authenticated');
//     }

//     final userData = await _authService.getUserData();
//     if (userData == null || userData['_id'] == null) {
//       throw Exception('User data not available');
//     }
    
//     // Use the correct endpoint format based on your API
//     final response = await _dio.get('/my'); // Changed from '/owner/$userId'
    
//     if (response.statusCode == 200) {
//       final List vehicles = response.data['vehicles'] ?? [];
//       return vehicles.map((v) => VehicleModel.fromJson(v)).toList();
//     }
//     throw Exception('Failed to load vehicles: ${response.statusCode}');
//   } on DioException catch (e) {
//     if (e.response?.statusCode == 404) {
//       // Handle 404 specifically
//       throw Exception('Endpoint not found. Please check API configuration');
//     }
//     throw Exception('Network error: ${e.message}');
//   } catch (e) {
//     throw Exception('Failed to fetch vehicles: ${e.toString()}');
//   }
// }
//   Future<Map<String, dynamic>> createVehicle({
//     required String make,
//     required String model,
//     required int year,
//   }) async {
//     try {
//       debugPrint('🚘 [createVehicle] Starting vehicle creation...');
//       debugPrint('   Make: $make, Model: $model, Year: $year');
      
//       final userData = await _authService.getUserData();
//       if (userData == null || userData['_id'] == null) {
//         debugPrint('🔴 No user data or ID found');
//         throw Exception('User not authenticated');
//       }

//       debugPrint('👤 User ID: ${userData['_id']}');
      
//       final response = await _dio.post(
//         '',
//         data: {
//           'owner': userData['_id'],
//           'make': make,
//           'model': model,
//           'year': year,
//         },
//       );

//       debugPrint('📦 Create vehicle response: ${response.statusCode}');
//       debugPrint('📦 Response data: ${response.data}');
      
//       if (response.statusCode == 201) {
//         debugPrint('🟢 Vehicle created successfully');
//         return {
//           'success': true,
//           'message': 'Vehicle added successfully',
//           'data': VehicleModel.fromJson(response.data),
//         };
//       }
      
//       debugPrint('🔴 Vehicle creation failed with status ${response.statusCode}');
//       return {
//         'success': false,
//         'message': response.data['message'] ?? 'Failed to add vehicle',
//       };
//     } on DioException catch (e) {
//       debugPrint('🔥 Dio error during vehicle creation: ${e.message}');
//       debugPrint('🔥 Response: ${e.response?.data}');
//       return {
//         'success': false,
//         'message': e.response?.data['message'] ?? 'Network error occurred',
//       };
//     } catch (e) {
//       debugPrint('💥 Unexpected error during vehicle creation: $e');
//       return {
//         'success': false,
//         'message': 'An unexpected error occurred',
//       };
//     }
//   }
// }

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:online_garage_management_system/services/auth_services.dart';
import 'package:online_garage_management_system/model/vehicle_model.dart';

class MyVehiclesService {
  static const String _baseUrl = 'https://online-garage-backend.onrender.com/api/v1/vehicles';
  final Dio _dio;
  final AuthServices _authService;

  MyVehiclesService({required AuthServices authService})
      : _dio = Dio(
          BaseOptions(
            baseUrl: _baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 60),
            headers: {'Content-Type': 'application/json'},
          ),
        ),
        _authService = authService {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _authService.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          try {
            final newToken = await _authService.refreshToken();
            if (newToken != null) {
              e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
              final response = await _dio.request(
                e.requestOptions.path,
                options: Options(
                  method: e.requestOptions.method,
                  headers: e.requestOptions.headers,
                ),
                data: e.requestOptions.data,
                queryParameters: e.requestOptions.queryParameters,
              );
              return handler.resolve(response);
            }
          } catch (refreshError) {
            return handler.reject(e);
          }
        }
        return handler.next(e);
      },
    ));
  }

  Future<List<VehicleModel>> fetchMyVehicles() async {
    try {
      final response = await _dio.get('/owner');
      
      if (response.statusCode == 200) {
        final List vehicles = response.data is List 
            ? response.data 
            : response.data['vehicles'] ?? [];
        return vehicles.map((v) => VehicleModel.fromJson(v)).toList();
      } 
      throw Exception('Failed to load vehicles: ${response.statusCode}');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final refreshResult = await _authService.refreshToken();
        if (refreshResult['success'] == true) {
          return await fetchMyVehicles();
        }
        throw Exception('Session expired. Please login again');
      }
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Failed to fetch vehicles: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> createVehicle({
    required String make,
    required String model,
    required int year,
  }) async {
    try {
      final userData = await _authService.getUserData();
      if (userData == null || userData['_id'] == null) {
        throw Exception('User not authenticated');
      }

      final response = await _dio.post(
        '',
        data: {
          'owner': userData['_id'],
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
        'message': e.response?.data['message'] ?? 'Network error occurred',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred',
      };
    }
  }
}