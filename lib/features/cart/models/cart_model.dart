class CartItemModel {
  final String id;
  final String serviceId;
  final String serviceTitle;
  final double price;
  final String slotDate;
  final String slotTime;
  final DateTime expiresAt;

  CartItemModel({
    required this.id,
    required this.serviceId,
    required this.serviceTitle,
    required this.price,
    required this.slotDate,
    required this.slotTime,
    required this.expiresAt,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['_id'],
      // service field can be an object (populated) or just an id string
      serviceId:
          json['service'] is Map ? json['service']['_id'] : json['service'],
      serviceTitle: json['serviceTitle'],
      price: (json['price'] as num).toDouble(),
      slotDate: json['slotDate'],
      slotTime: json['slotTime'],
      expiresAt: DateTime.parse(json['expiresAt']),
    );
  }
}

class CartModel {
  final String id;
  final List<CartItemModel> items;
  final double total;

  CartModel({
    required this.id,
    required this.items,
    required this.total,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final cart = json['cart'];
    return CartModel(
      id: cart['_id'],
      items: (cart['items'] as List)
          .map((i) => CartItemModel.fromJson(i))
          .toList(),
      total: (json['total'] as num).toDouble(),
    );
  }
}
