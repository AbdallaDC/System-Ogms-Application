
// class AssignModel {
//   final String id;
//   final String assignId;
//   final String status;
//   final String? createdBy;
//   final String? transferredBy;
//   final String? transferReason;
//   final String createdAt;
//   final BookingData? booking;
//   final UserData? user;
//   final List<UsedInventoryItem> usedInventory;
//   final List<TransferHistoryItem> transferHistory;

//   AssignModel({
//     required this.id,
//     required this.assignId,
//     required this.status,
//     this.createdBy,
//     this.transferredBy,
//     this.transferReason,
//     required this.createdAt,
//     this.booking,
//     this.user,
//     required this.usedInventory,
//     required this.transferHistory,
//   });

//   factory AssignModel.fromJson(Map<String, dynamic> json) {
//     return AssignModel(
//       id: json['_id'] ?? '',
//       assignId: json['assign_id'] ?? '',
//       status: json['status'] ?? '',
//       createdBy: json['createdBy'],
//       transferredBy: json['transferredBy'],
//       transferReason: json['transferReason'],
//       createdAt: json['createdAt'] ?? '',
//       booking: json['booking_id'] != null ? BookingData.fromJson(json['booking_id']) : null,
//       user: json['user_id'] != null ? UserData.fromJson(json['user_id']) : null,
//       usedInventory: (json['usedInventory'] as List<dynamic>?)
//               ?.map((item) => UsedInventoryItem.fromJson(item))
//               .toList() ??
//           [],
//       transferHistory: (json['transferHistory'] as List<dynamic>?)
//               ?.map((item) => TransferHistoryItem.fromJson(item))
//               .toList() ??
//           [],
//     );
//   }
// }

// class BookingData {
//   final String id;
//   final String bookingDate;
//   final String status;
//   final ServiceData? service;

//   BookingData({
//     required this.id,
//     required this.bookingDate,
//     required this.status,
//     this.service,
//   });

//   factory BookingData.fromJson(Map<String, dynamic> json) {
//     return BookingData(
//       id: json['_id'] ?? '',
//       bookingDate: json['booking_date'] ?? '',
//       status: json['status'] ?? '',
//       service: json['service_id'] != null ? ServiceData.fromJson(json['service_id']) : null,
//     );
//   }
// }

// class ServiceData {
//   final String id;
//   final String serviceName;
//   final double price;

//   ServiceData({
//     required this.id,
//     required this.serviceName,
//     required this.price,
//   });

//   factory ServiceData.fromJson(Map<String, dynamic> json) {
//     return ServiceData(
//       id: json['_id'] ?? '',
//       serviceName: json['service_name'] ?? '',
//       price: (json['price'] ?? 0).toDouble(),
//     );
//   }
// }

// class UserData {
//   final String id;
//   final String name;
//   final String email;
//   final String? phone;

//   UserData({
//     required this.id,
//     required this.name,
//     required this.email,
//     this.phone,
//   });

//   factory UserData.fromJson(Map<String, dynamic> json) {
//     return UserData(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? '',
//       email: json['email'] ?? '',
//       phone: json['phone'],
//     );
//   }
// }

// class UsedInventoryItem {
//   final String itemName;
//   final int quantity;

//   UsedInventoryItem({
//     required this.itemName,
//     required this.quantity,
//   });

//   factory UsedInventoryItem.fromJson(Map<String, dynamic> json) {
//     final item = json['item'] is Map<String, dynamic> ? json['item'] : {};
//     return UsedInventoryItem(
//       itemName: item['name'] ?? 'Unknown Item',
//       quantity: json['quantity'] ?? 0,
//     );
//   }
// }

// class TransferHistoryItem {
//   final String fromName;
//   final String toName;
//   final String reason;
//   final String date;

//   TransferHistoryItem({
//     required this.fromName,
//     required this.toName,
//     required this.reason,
//     required this.date,
//   });

//   factory TransferHistoryItem.fromJson(Map<String, dynamic> json) {
//   final from = json['from'];
//   final to = json['to'];

//   return TransferHistoryItem(
//     fromName: (from is Map && from.containsKey('name')) 
//         ? from['name'] ?? 'Unknown'
//         : from?.toString() ?? 'Unknown',
//     toName: (to is Map && to.containsKey('name')) 
//         ? to['name'] ?? 'Unknown'
//         : to?.toString() ?? 'Unknown',
//     reason: json['reason'] ?? '',
//     date: json['date'] ?? '',
//   );
// }


// }



class AssignModel {
  final String id;
  final String assignId;
  final String status;
  final String? createdBy;
  final String? transferredBy;
  final String? transferReason;
  final String createdAt;
  final BookingData? booking;
  final UserData? user;
  final List<UsedInventoryItem> usedInventory;
  final List<TransferHistoryItem> transferHistory;

  AssignModel({
    required this.id,
    required this.assignId,
    required this.status,
    this.createdBy,
    this.transferredBy,
    this.transferReason,
    required this.createdAt,
    this.booking,
    this.user,
    required this.usedInventory,
    required this.transferHistory,
  });

  factory AssignModel.fromJson(Map<String, dynamic> json) {
    // Helper to safely parse nested objects
    dynamic safeParse(dynamic data) {
      if (data is Map<String, dynamic>) return data;
      if (data is String) return {'_id': data};
      return null;
    }

    return AssignModel(
      id: json['_id']?.toString() ?? '',
      assignId: json['assign_id']?.toString() ?? '',
      status: json['status']?.toString() ?? 'pending',
      createdBy: json['createdBy']?.toString(),
      transferredBy: json['transferredBy']?.toString(),
      transferReason: json['transferReason']?.toString(),
      createdAt: json['createdAt']?.toString() ?? '',
      booking: json['booking_id'] != null 
          ? BookingData.fromJson(safeParse(json['booking_id']))
          : null,
      user: json['user_id'] != null 
          ? UserData.fromJson(safeParse(json['user_id']))
          : null,
      usedInventory: (json['usedInventory'] as List<dynamic>?)
              ?.map((item) => UsedInventoryItem.fromJson(item))
              .toList() ??
          [],
      transferHistory: (json['transferHistory'] as List<dynamic>?)
              ?.map((item) => TransferHistoryItem.fromJson(item))
              .toList() ??
          [],
    );
  }
}

class BookingData {
  final String id;
  final String bookingDate;
  final String status;
  final ServiceData? service;

  BookingData({
    required this.id,
    required this.bookingDate,
    required this.status,
    this.service,
  });

  factory BookingData.fromJson(Map<String, dynamic> json) {
    return BookingData(
      id: json['_id']?.toString() ?? '',
      bookingDate: json['booking_date']?.toString() ?? '',
      status: json['status']?.toString() ?? 'pending',
      service: json['service_id'] != null
          ? ServiceData.fromJson(
              json['service_id'] is Map<String, dynamic>
                  ? json['service_id']
                  : {'_id': json['service_id'].toString()})
          : null,
    );
  }
}

class ServiceData {
  final String id;
  final String serviceName;
  final double price;

  ServiceData({
    required this.id,
    required this.serviceName,
    required this.price,
  });

  factory ServiceData.fromJson(Map<String, dynamic> json) {
    return ServiceData(
      id: json['_id']?.toString() ?? '',
      serviceName: json['service_name']?.toString() ?? 'Unknown Service',
      price: (json['price'] is num ? json['price'].toDouble() : 0.0),
    );
  }
}

class UserData {
  final String id;
  final String name;
  final String email;
  final String? phone;

  UserData({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown User',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString(),
    );
  }
}

class UsedInventoryItem {
  final String itemName;
  final int quantity;

  UsedInventoryItem({
    required this.itemName,
    required this.quantity,
  });

  factory UsedInventoryItem.fromJson(Map<String, dynamic> json) {
    final item = json['item'] is Map ? json['item'] : {};
    return UsedInventoryItem(
      itemName: item['name']?.toString() ?? 'Unknown Item',
      quantity: (json['quantity'] is int ? json['quantity'] : 0),
    );
  }
}

class TransferHistoryItem {
  final String fromName;
  final String toName;
  final String reason;
  final String date;

  TransferHistoryItem({
    required this.fromName,
    required this.toName,
    required this.reason,
    required this.date,
  });

  factory TransferHistoryItem.fromJson(Map<String, dynamic> json) {
    final from = json['from'];
    final to = json['to'];

    return TransferHistoryItem(
      fromName: (from is Map && from['name'] != null)
          ? from['name'].toString()
          : from?.toString() ?? 'Unknown',
      toName: (to is Map && to['name'] != null)
          ? to['name'].toString()
          : to?.toString() ?? 'Unknown',
      reason: json['reason']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
    );
  }
}