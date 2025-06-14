// // // import 'package:dio/dio.dart';
// // // import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// // // import 'package:online_garage_management_system/model/assign_model.dart';

// // // class AssignService {
// // //   final Dio _dio = Dio();
// // //   final storage = const FlutterSecureStorage();

// // //   Future<List<AssignModel>> fetchMyAssignments() async {
// // //     try {
// // //       final token = await storage.read(key: 'token');
// // //       if (token == null) throw Exception("No auth token found");

// // //       final response = await _dio.get(
// // //         'https://online-garage-backend.onrender.com/api/v1/assigns',
// // //         options: Options(
// // //   headers: {
// // //     'Authorization': 'Token $token', 
// // //     'Content-Type': 'application/json',
// // //   },
// // // ),

// // //       );

// // //       if (response.statusCode == 200) {
// // //         final List<dynamic> data = response.data['data'];
// // //         return data.map((e) => AssignModel.fromJson(e)).toList();
// // //       } else {
// // //         throw Exception("Failed to load assigned work");
// // //       }
// // //     } catch (e) {
// // //       throw Exception("AssignService error: $e");
// // //     }
// // //   }
// // // }


// // import 'package:dio/dio.dart';
// // import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// // import 'package:online_garage_management_system/model/assign_model.dart';
// // import 'package:online_garage_management_system/services/auth_services.dart';

// // class AssignService {
// //   final Dio _dio = Dio();
// //   final storage = const FlutterSecureStorage();

// //   Future<List<AssignModel>> fetchMyAssignments() async {
// //     try {
// //       final token = await storage.read(key: 'token');
// //       if (token == null) throw Exception("No auth token found");

// //       final userData = await AuthServices().getUserData();
// //       final userId = userData?['_id'];
// //       if (userId == null) throw Exception("No user ID found");

// //       final response = await _dio.get(
// //         'https://online-garage-backend.onrender.com/api/v1/assigns/user/$userId',
// //         options: Options(
// //           headers: {
// //             'Authorization': 'Token $token', // ✅ Token, not Bearer
// //             'Content-Type': 'application/json',
// //           },
// //         ),
// //       );

// //       if (response.statusCode == 200) {
// //         final List<dynamic> data = response.data['data'];
// //         return data.map((e) => AssignModel.fromJson(e)).toList();
// //       } else {
// //         throw Exception("Failed to load assigned work: ${response.statusCode}");
// //       }
// //     } on DioException catch (e) {
// //       throw Exception("AssignService Dio error: ${e.response?.data['message'] ?? e.message}");
// //     } catch (e) {
// //       throw Exception("AssignService general error: $e");
// //     }
// //   }
// // }


// import 'package:Garage/model/assign_model.dart';
// import 'package:Garage/services/auth_services.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';


// class AssignService {
//   final Dio _dio = Dio();
//   final storage = const FlutterSecureStorage();

// //   Future<bool> updateStatus(String assignId, String status) async {
// //   final token = await storage.read(key: 'token');
// //   if (token == null) throw Exception("Token not found");

// //   final response = await _dio.patch(
// //     'https://online-garage-backend.onrender.com/api/v1/assigns/$assignId/status',
// //     data: {'status': status},
// //     options: Options(
// //       headers: {
// //         'Authorization': 'Token $token',
// //         'Content-Type': 'application/json',
// //       },
// //     ),
// //   );

// //   if (response.statusCode == 200) {
// //     return true;
// //   } else {
// //     throw Exception("Failed to update status");
// //   }
// // }

// Future<bool> updateStatus(String assignId, String newStatus) async {
//   final token = await storage.read(key: 'token');
//   if (token == null) throw Exception("No auth token");

//   final response = await _dio.patch(
//     'https://online-garage-backend.onrender.com/api/v1/assigns/$assignId/status',
//     data: {'status': newStatus},
//     options: Options(
//       headers: {
//         'Authorization': 'Token $token',
//         'Content-Type': 'application/json',
//       },
//     ),
//   );

//   return response.statusCode == 200;
// }


//   Future<List<AssignModel>> fetchMyAssignments() async {
//     try {
//       // Get stored token
//       final token = await storage.read(key: 'token');
//       if (token == null) throw Exception("No auth token found");

//       // Get logged-in user ID
//       final userData = await AuthServices().getUserData();
//       final userId = userData?['_id'];
//       if (userId == null) throw Exception("User ID not found");

//       // Make the API call
//       final response = await _dio.get(
//         'https://online-garage-backend.onrender.com/api/v1/assigns/user/$userId',
//         options: Options(
//           headers: {
//             'Authorization': 'Token $token', // ✅ WaafiPay-style token
//             'Content-Type': 'application/json',
//           },
//         ),
//       );

//       debugPrint("AssignService: Status ${response.statusCode}");
//       debugPrint("AssignService raw response: ${response.data}");

//       // Handle response
//       if (response.statusCode == 200) {
//        final rawData = response.data['assign']; // ✅ correct


//         if (rawData is List) {
//           return rawData.map((e) => AssignModel.fromJson(e)).toList();
//         } else {
//           debugPrint("AssignService: data was null or not a List");
//           return [];
//         }
//       } else {
//         throw Exception("Failed to load assigned work: ${response.statusCode}");
//       }
//     } on DioException catch (e) {
//       throw Exception("AssignService Dio error: ${e.response?.data['message'] ?? e.message}");
//     } catch (e) {
//       throw Exception("AssignService general error: $e");
//     }
//   }
// }
