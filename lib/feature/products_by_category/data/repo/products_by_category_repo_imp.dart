import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/products_by_category/data/repo/products_by_category_data_source_interface.dart';
import 'package:shopping_app/feature/products_by_category/domain/repo/products_by_category_repo_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProductsByCategoryRepoInterface)
class ProductsByCategoryRepoImp
    implements ProductsByCategoryRepoInterface {
  final ProductsByCategoryDataSourceInterface dataSource;

  ProductsByCategoryRepoImp({
    required this.dataSource,
  });

  @override
  Future<ResultApi<ModelProduct>> getProductsByCategory(
      String slug,
      ) async {
    return await dataSource.getProductsByCategory(slug);
  }
}