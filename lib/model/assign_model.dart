class AssignModel {
  final String id;
  final String? userId;
  final String bookingId;
  late final String status;
  final String? createdAt;

  AssignModel({
    required this.id,
    this.userId,
    required this.bookingId,
    required this.status,
    this.createdAt,
  });

  factory AssignModel.fromJson(Map<String, dynamic> json) {
    return AssignModel(
      id: json['_id'],
      userId: json['user_id'] is String
          ? json['user_id']
          : json['user_id']?['_id'],
      bookingId: json['booking_id'] is String
          ? json['booking_id']
          : json['booking_id']?['_id'],
      status: json['status'] ?? 'pending',
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user_id': userId,
      'booking_id': bookingId,
      'status': status,
      'createdAt': createdAt,
    };
  }
}
