class SlotModel {
  final String id;
  final String date;
  final String time;
  final int capacity;
  final int bookedCount;

  SlotModel({
    required this.id,
    required this.date,
    required this.time,
    required this.capacity,
    required this.bookedCount,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json['_id'],
      date: json['date'],
      time: json['time'],
      capacity: json['capacity'],
      bookedCount: json['bookedCount'] ?? 0,
    );
  }

  // Check if slot still has space
  bool get isAvailable => bookedCount < capacity;
}

class ServiceModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final int duration; // in minutes
  final String category;
  final String image;
  final List<SlotModel> slots;

  ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.category,
    required this.image,
    required this.slots,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      duration: json['duration'],
      category: json['category'],
      image: json['image'] ?? '',
      // slots may not exist in list view (we excluded them)
      slots: json['slots'] != null
          ? (json['slots'] as List).map((s) => SlotModel.fromJson(s)).toList()
          : [],
    );
  }
}
