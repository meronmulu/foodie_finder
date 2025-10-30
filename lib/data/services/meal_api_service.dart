import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';

class MealApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  Future<Response> getMealsByName(String name) async {
    return await _dio.get('/search.php?s=$name');
  }

  Future<Response> getMealDetail(String id) async {
    return await _dio.get('/lookup.php?i=$id');
  }

  Future<Response> getRandomMeal() async {
    return await _dio.get('/random.php');
  }
}
