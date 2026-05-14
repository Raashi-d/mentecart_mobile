class BookingModel {
  final String id;
  final String serviceTitle;
  final double price;
  final String slotDate;
  final String slotTime;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.serviceTitle,
    required this.price,
    required this.slotDate,
    required this.slotTime,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['_id'],
      serviceTitle: json['serviceTitle'],
      price: (json['price'] as num).toDouble(),
      slotDate: json['slotDate'],
      slotTime: json['slotTime'],
      status: json['status'],
      paymentMethod: json['paymentMethod'],
      paymentStatus: json['paymentStatus'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  // Color coding for status badges
  // Used in UI to show green/orange/red badges
  bool get isConfirmed => status == 'confirmed';
  bool get isCancelled => status == 'cancelled';
  bool get isCompleted => status == 'completed';
}
