import 'package:dio/dio.dart';
import 'package:shopping_app/core/constants/api_constants.dart';
import 'package:shopping_app/core/constants/app_keys.dart';
import 'package:shopping_app/core/helper/app_secure_storage.dart';
import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_category.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_interface.dart';

class HomeDataSourceImp implements HomeDataSourceInterface {
  HomeDataSourceImp(this._secureStorage);

  final AppSecureStorage _secureStorage;

  final Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  @override
  Future<ResultApi<ModelProduct>> getProduct(String? categorySlug) async {
    try {
      final token = await _secureStorage.read(AppKeys.token);
      final path = categorySlug == null
          ? ApiConstants.getAllProduct
          : '${ApiConstants.getProductsByCategory}/$categorySlug';
      final response = await _dio.get(
        path,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return Success(ModelProduct.fromJson(response.data));
    } on DioException catch (e) {
      return Error(_errorMessage(e));
    } catch (e) {
      return Error('Error fetching products: $e');
    }
  }

  @override
  Future<ResultApi<ModelCategory>> getCategorys() async {
    try {
      final token = await _secureStorage.read(AppKeys.token);
      final response = await _dio.get(
        ApiConstants.getAllCategories,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return Success(ModelCategory.fromJson(response.data));
    } on DioException catch (e) {
      return Error(_errorMessage(e));
    } catch (e) {
      return Error('Error fetching categories: $e');
    }
  }

  String _errorMessage(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    return ' $e.message}';
  }
}
