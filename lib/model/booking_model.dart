// // class BookingModel {
// //   final String? id;
// //   final String? userId;
// //   final String? vehicleId;
// //   final String? serviceId;
// //   final String? bookingDate;
// //   final String? status;

// //   BookingModel({
// //     this.id,
// //     this.userId,
// //     this.vehicleId,
// //     this.serviceId,
// //     this.bookingDate,
// //     this.status,
// //   });

// //   factory BookingModel.fromJson(Map<String, dynamic> json) {
// //     return BookingModel(
// //       id: json['_id'],
// //       userId:
// //           json['user_id'] is String ? json['user_id'] : json['user_id']?['_id'],
// //       vehicleId:
// //           json['vehicle_id'] is String
// //               ? json['vehicle_id']
// //               : json['vehicle_id']?['_id'],
// //       serviceId:
// //           json['service_id'] is String
// //               ? json['service_id']
// //               : json['service_id']?['_id'],
// //       bookingDate: json['booking_date'],
// //       status: json['status'],
// //     );
// //   }

// //   Map<String, dynamic> toJson() {
// //     return {
// //       '_id': id,
// //       'user_id': userId,
// //       'vehicle_id': vehicleId,
// //       'service_id': serviceId,
// //       'booking_date': bookingDate,
// //       'status': status,
// //     };
// //   }
// // }


// class BookingModel {
//   final String? id;
//   final String? userId;
//   final String? serviceId;
//   final String? bookingDate;
//   final String? status;

//   BookingModel({
//     this.id,
//     this.userId,
//     this.serviceId,
//     this.bookingDate,
//     this.status,
//   });

//   factory BookingModel.fromJson(Map<String, dynamic> json) {
//     return BookingModel(
//       id: json['_id'] ?? json['booking_id'],
//       userId: _extractId(json['user_id']),
//       serviceId: _extractId(json['service_id']),
//       bookingDate: json['booking_date'],
//       status: json['status'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       '_id': id,
//       'user_id': userId,
//       'service_id': serviceId,
//       'booking_date': bookingDate,
//       'status': status,
//     };
//   }

//   static String? _extractId(dynamic field) {
//     if (field is String) return field;
//     if (field is Map<String, dynamic>) return field['_id'];
//     return null;
//   }
// }


class BookingModel {
  final String? id;
  final String? userId;
  final String? serviceId;
  final String? serviceName; // <-- Add this
  final String? bookingDate;
  final String? status;

  BookingModel({
    this.id,
    this.userId,
    this.serviceId,
    this.serviceName,
    this.bookingDate,
    this.status,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final service = json['service_id'];
    return BookingModel(
      id: json['_id'],
      userId: _extractId(json['user_id']),
      serviceId: _extractId(service),
      serviceName: service is Map ? service['service_name'] : null, // <-- extract name
      bookingDate: json['booking_date'],
      status: json['status'],
    );
  }

  static String? _extractId(dynamic field) {
    if (field is String) return field;
    if (field is Map<String, dynamic>) return field['_id'];
    return null;
  }
}

