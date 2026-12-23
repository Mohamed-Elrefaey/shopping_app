import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_category.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source_interface.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_interface.dart';

class HomeRepoImp implements HomeRepoInterface {
  final HomeDataSourceInterface dataSource;

  HomeRepoImp({required this.dataSource});

  @override
  Future<ResultApi<ModelProduct>> getProduct(String? categorySlug) async =>
      await dataSource.getProduct(categorySlug);

  @override
  Future<ResultApi<ModelCategory>> getCategorys() async =>
      await dataSource.getCategorys();
}
