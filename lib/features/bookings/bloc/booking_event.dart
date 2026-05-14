import 'package:equatable/equatable.dart';

abstract class BookingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Triggered from checkout screen
class CheckoutRequested extends BookingEvent {}

// Load all bookings
class LoadBookings extends BookingEvent {}

// Cancel a booking
class CancelBooking extends BookingEvent {
  final String bookingId;

  CancelBooking({required this.bookingId});

  @override
  List<Object?> get props => [bookingId];
}
