import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import '../../../core/storage/token_storage.dart';
import '../models/user_model.dart';

class AuthRepository {
  final _dio = ApiClient().dio;

  // Call POST /auth/signup
  Future<UserModel> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post('/auth/signup', data: {
        'name': name,
        'email': email,
        'password': password,
      });

      final user = UserModel.fromJson(response.data);

      // Save token to device after successful signup
      await TokenStorage.saveToken(user.token);

      return user;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // Call POST /auth/login
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      final user = UserModel.fromJson(response.data);

      // Save token to device after successful login
      await TokenStorage.saveToken(user.token);

      return user;
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // Clear token on logout
  Future<void> logout() async {
    await TokenStorage.deleteToken();
  }
}
