import 'package:equatable/equatable.dart';
import '../models/booking_model.dart';

abstract class BookingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

// Checkout succeeded — holds created bookings
class CheckoutSuccess extends BookingState {
  final List<BookingModel> bookings;

  CheckoutSuccess({required this.bookings});

  @override
  List<Object?> get props => [bookings];
}

// Bookings list loaded
class BookingsLoaded extends BookingState {
  final List<BookingModel> bookings;

  BookingsLoaded({required this.bookings});

  @override
  List<Object?> get props => [bookings];
}

// Booking cancelled successfully
class BookingCancelled extends BookingState {}

class BookingError extends BookingState {
  final String message;

  BookingError({required this.message});

  @override
  List<Object?> get props => [message];
}
