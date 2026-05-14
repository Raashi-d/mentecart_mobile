import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import '../models/booking_model.dart';

class BookingRepository {
  final _dio = ApiClient().dio;

  // POST /bookings/checkout — converts cart to bookings
  Future<List<BookingModel>> checkout() async {
    try {
      final response = await _dio.post('/bookings/checkout');
      final bookings = (response.data['bookings'] as List)
          .map((b) => BookingModel.fromJson(b))
          .toList();
      return bookings;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // GET /bookings — all bookings for this user
  Future<List<BookingModel>> getUserBookings() async {
    try {
      final response = await _dio.get('/bookings');
      final bookings = (response.data['bookings'] as List)
          .map((b) => BookingModel.fromJson(b))
          .toList();
      return bookings;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // POST /bookings/:id/cancel
  Future<BookingModel> cancelBooking(String bookingId) async {
    try {
      final response = await _dio.post('/bookings/$bookingId/cancel');
      return BookingModel.fromJson(response.data['booking']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
