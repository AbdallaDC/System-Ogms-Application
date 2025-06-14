// class PaymentModel {
//   final String? id;
//   final String? serviceName;
//   final String? method;
//   final String? date;
//   final double? amount;
//   final String? status;

//   PaymentModel({
//     this.id,
//     this.serviceName,
//     this.method,
//     this.date,
//     this.amount,
//     this.status,
//   });

//   factory PaymentModel.fromJson(Map<String, dynamic> json) {
//     return PaymentModel(
//       id: json['_id'],
//       serviceName: json['service_id']?['service_name'],
//       method: json['method'],
//       date: json['createdAt'],
//       amount: (json['amount'] as num?)?.toDouble(),
//       status: json['status'],
//     );
//   }
// }


class PaymentModel {
  final String id;
  final String serviceName;
  final String paymentMethod;
  final String date;
  final double amount;
  final String status;

  PaymentModel({
    required this.id,
    required this.serviceName,
    required this.paymentMethod,
    required this.date,
    required this.amount,
    required this.status,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['_id'] ?? '',
      serviceName: json['service_id']?['service_name'] ?? '',
      paymentMethod: json['method'] ?? '',
      date: json['createdAt'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status']?.toString().toLowerCase() ?? '',
    );
  }
}