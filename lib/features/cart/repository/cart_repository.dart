import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import '../models/cart_model.dart';

class CartRepository {
  final _dio = ApiClient().dio;

  // GET /cart
  Future<CartModel> getCart() async {
    try {
      final response = await _dio.get('/cart');
      return CartModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // POST /cart/items
  Future<CartModel> addItem({
    required String serviceId,
    required String slotDate,
    required String slotTime,
  }) async {
    try {
      final response = await _dio.post('/cart/items', data: {
        'serviceId': serviceId,
        'slotDate': slotDate,
        'slotTime': slotTime,
      });
      return CartModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // DELETE /cart/items/:itemId
  Future<CartModel> removeItem(String itemId) async {
    try {
      final response = await _dio.delete('/cart/items/$itemId');
      return CartModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
