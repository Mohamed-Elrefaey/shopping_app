import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/products_by_category/domain/repo/products_by_category_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductsByCategoryUseCase {
  final ProductsByCategoryRepoInterface repo;

  GetProductsByCategoryUseCase({
    required this.repo,
  });

  Future<ResultApi<ModelProduct>> call(String slug) async {
    return await repo.getProductsByCategory(slug);
  }
}