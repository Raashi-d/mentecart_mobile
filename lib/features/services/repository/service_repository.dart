import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import '../models/service_model.dart';

class ServiceRepository {
  final _dio = ApiClient().dio;

  // GET /services with optional filters
  Future<Map<String, dynamic>> getServices({
    String? category,
    String? search,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      // Build query params dynamically
      final params = <String, dynamic>{
        'page': page,
        'limit': limit,
      };
      if (category != null) params['category'] = category;
      if (search != null && search.isNotEmpty) params['search'] = search;

      final response = await _dio.get('/services', queryParameters: params);

      final services = (response.data['services'] as List)
          .map((s) => ServiceModel.fromJson(s))
          .toList();

      return {
        'services': services,
        'total': response.data['total'],
        'hasMore': response.data['hasMore'],
      };
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  // GET /services/:id — full detail with slots
  Future<ServiceModel> getServiceById(String id) async {
    try {
      final response = await _dio.get('/services/$id');
      return ServiceModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
