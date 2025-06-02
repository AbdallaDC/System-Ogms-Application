// class ServiceModel {
//   final String? id;
//   final String serviceName;
//   final String description;
//   final double price;

//   ServiceModel({
//     this.id,
//     required this.serviceName,
//     required this.description,
//     required this.price,
//   });

//   factory ServiceModel.fromJson(Map<String, dynamic> json) {
//     return ServiceModel(
//       id: json['_id'],
//       serviceName: json['service_name'],
//       description: json['description'],
//       price: (json['price'] as num).toDouble(),
//     );
//   }
// }


class ServiceModel {
  final String? id;
  final String serviceName;
  final String description;
  final double price;

  ServiceModel({
    this.id,
    required this.serviceName,
    required this.description,
    required this.price,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['_id'],
      serviceName: json['service_name'] ?? 'Unnamed Service',
      description: json['description'] ?? 'No description available',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
    );
  }
}