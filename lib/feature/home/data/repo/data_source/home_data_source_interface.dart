import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_category.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';

abstract class HomeDataSourceInterface {
  Future<ResultApi<ModelProduct>> getProduct(String? categorySlug);
  Future<ResultApi<ModelCategory>> getCategorys();
}
