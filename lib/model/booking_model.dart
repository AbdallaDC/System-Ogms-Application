class BookingModel {
  final String? id;
  final String? userId;
  final String? vehicleId;
  final List<String>? serviceIds;
  final String? bookingDate;

  BookingModel({
    this.id,
    this.userId,
    this.vehicleId,
    this.serviceIds,
    this.bookingDate,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['_id'],
      userId: json['user_id'],
      vehicleId: json['vehicle_id'],
      serviceIds: List<String>.from(json['service_id'] ?? []),
      bookingDate: json['booking_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user_id': userId,
      'vehicle_id': vehicleId,
      'service_id': serviceIds,
      'booking_date': bookingDate,
    };
  }
}
