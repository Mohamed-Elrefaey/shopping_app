import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shopping_app/core/constants/api_constants.dart';
import 'package:shopping_app/core/constants/app_keys.dart';
import 'package:shopping_app/core/helper/app_secure_storage.dart';
import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_category.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_interface.dart';

class HomeDataSourceImp implements HomeDataSourceInterface {
  HomeDataSourceImp([AppSecureStorage? secureStorage])
    : _secureStorage =
          secureStorage ?? AppSecureStorage(const FlutterSecureStorage());

  final AppSecureStorage _secureStorage;
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  static const String _devToken = String.fromEnvironment(
    'DEV_TOKEN',
    defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZiMjg2NTVjZGMwZTk3MjhjNzMzM2U0NyIsImlhdCI6MTc5NzgwOTUyMCwiZXhwIjoxODAwNDAxNTIwfQ.AzTmdLkmgqJJe6j-rIyLutY0xkE_jXUiRHoaplXUqU8',
  );

  Future<String> _getToken() async {
    String token = await _secureStorage.read(AppKeys.token);
    return token.isEmpty ? _devToken : token;
  }

  @override
  Future<ResultApi<ModelProduct>> getProduct(String? categorySlug) async {
    try {
      String token = await _getToken();
      String path = categorySlug == null
          ? ApiConstants.getAllProduct
          : '${ApiConstants.getProductsByCategory}/$categorySlug';
      var response = await _dio.get(
        path,
        // limit = 0 → الـ API ترجع كل المنتجات بدل أول 10 بس
        queryParameters: {'limit': 0},
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return Success(ModelProduct.fromJson(response.data));
    } on DioException catch (e) {
      return Error("Failed to load products: ${_errorMessage(e)}");
    } catch (e) {
      return Error("Error fetching products: $e");
    }
  }

  @override
  Future<ResultApi<ModelCategory>> getCategorys() async {
    try {
      String token = await _getToken();
      var response = await _dio.get(
        ApiConstants.getAllCategories,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return Success(ModelCategory.fromJson(response.data));
    } on DioException catch (e) {
      return Error("Failed to load categories: ${_errorMessage(e)}");
    } catch (e) {
      return Error("Error fetching categories: $e");
    }
  }

  String _errorMessage(DioException e) {
    var data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    return e.message ?? 'Something went wrong';
  }
}
