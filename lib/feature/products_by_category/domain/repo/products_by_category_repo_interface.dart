import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';

abstract class ProductsByCategoryRepoInterface {
  Future<ResultApi<ModelProduct>> getProductsByCategory(String slug);
}