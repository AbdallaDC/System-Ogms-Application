
// class VehicleModel {
//   final String id;
//   final String make;
//   final String model;
//   final int year;
//   final String ownerId;
//   final DateTime createdAt;
//   final DateTime updatedAt;

//   VehicleModel({
//     required this.id,
//     required this.make,
//     required this.model,
//     required this.year,
//     required this.ownerId,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory VehicleModel.fromJson(Map<String, dynamic> json) {
//     // Handle both '.id' and '_id' formats
//     final id = json['.id'] ?? json['_id'] ?? '';
//     final ownerId = json['owner'] is String 
//         ? json['owner'] 
//         : (json['owner']?['.id'] ?? json['owner']?['_id'] ?? '');

//     return VehicleModel(
//       id: id,
//       make: json['make'] ?? '',
//       model: json['model'] ?? '',
//       year: json['year'] ?? 0,
//       ownerId: ownerId,
//       createdAt: DateTime.parse(json['createdAt']),
//       updatedAt: DateTime.parse(json['updatedAt']),
//     );
//   }
// }

class VehicleModel {
  final String id;
  final String make;
  final String model;
  final int year;
  final String ownerId;
  final DateTime createdAt;
  final DateTime updatedAt;

  VehicleModel({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.ownerId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    // Handle both '.id' and '_id' formats
    final id = json['.id'] ?? json['_id'] ?? json['id'] ?? '';
    final ownerId = json['owner'] is String 
        ? json['owner'] 
        : (json['owner']?['.id'] ?? json['owner']?['_id'] ?? json['owner']?['id'] ?? '');

    return VehicleModel(
      id: id,
      make: json['make'] ?? '',
      model: json['model'] ?? '',
      year: json['year'] is int ? json['year'] : int.tryParse(json['year']?.toString() ?? '0') ?? 0,
      ownerId: ownerId,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'].toString())
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt'].toString())
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'make': make,
    'model': model,
    'year': year,
    'owner': ownerId,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };
}