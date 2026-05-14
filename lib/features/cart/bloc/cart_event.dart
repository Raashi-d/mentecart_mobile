import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Load the current cart
class LoadCart extends CartEvent {}

// Add a service slot to cart
class AddToCart extends CartEvent {
  final String serviceId;
  final String slotDate;
  final String slotTime;

  AddToCart({
    required this.serviceId,
    required this.slotDate,
    required this.slotTime,
  });

  @override
  List<Object?> get props => [serviceId, slotDate, slotTime];
}

// Remove an item from cart
class RemoveFromCart extends CartEvent {
  final String itemId;

  RemoveFromCart({required this.itemId});

  @override
  List<Object?> get props => [itemId];
}
