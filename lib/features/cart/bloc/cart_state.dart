import 'package:equatable/equatable.dart';
import '../models/cart_model.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final CartModel cart;

  CartLoaded({required this.cart});

  @override
  List<Object?> get props => [cart];
}

// Used when adding item — shows spinner on button only
class CartItemAdding extends CartState {}

// Success feedback after adding
class CartItemAdded extends CartState {}

class CartError extends CartState {
  final String message;

  CartError({required this.message});

  @override
  List<Object?> get props => [message];
}
