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
  final Dio _dio = Dio(
    BaseOptions(baseUrl: ApiConstants.baseUrl),
  );

  final StartupHelper _startupHelper;

  ProductsByCategoryDataSourceImp(this._startupHelper);


  @override
  Future<ResultApi<ModelProduct>> getProductsByCategory(
      String slug,
      ) async {
    try {
      String token = _startupHelper.token;
      var response = await _dio.get(
        '${ApiConstants.getProductsByCategory}/$slug',
        queryParameters: {
          'skip': 0,
          'limit': 5,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      return Success(ModelProduct.fromJson(response.data));
    } on DioException catch (e) {
      return Error(
        'Failed to load products: ${_errorMessage(e)}',
      );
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
