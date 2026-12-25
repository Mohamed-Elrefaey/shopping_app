import 'package:dio/dio.dart';
import 'package:shopping_app/core/constants/api_constants.dart';
import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';

import 'products_by_category_data_source_interface.dart';

import 'package:injectable/injectable.dart';
import 'package:shopping_app/core/helper/startup_helper.dart';

@Injectable(as: ProductsByCategoryDataSourceInterface)
class ProductsByCategoryDataSourceImp
    implements ProductsByCategoryDataSourceInterface {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));

  ProductsByCategoryDataSourceImp();

  Future<String> _getToken() async {
    return 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjZiMjg2NTVjZGMwZTk3MjhjNzMzM2U0NyIsImlhdCI6MTc5NzgwOTUyMCwiZXhwIjoxODAwNDAxNTIwfQ.AzTmdLkmgqJJe6j-rIyLutY0xkE_jXUiRHoaplXUqU8';
  }

  @override
  Future<ResultApi<ModelProduct>> getProductsByCategory(String slug) async {
    try {
      String token = await _getToken();
      var response = await _dio.get(
        '${ApiConstants.getProductsByCategory}/$slug',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return Success(ModelProduct.fromJson(response.data));
    } on DioException catch (e) {
      return Error('Failed to load products: ${_errorMessage(e)}');
    } catch (e) {
      return Error('Error fetching products: $e');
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
