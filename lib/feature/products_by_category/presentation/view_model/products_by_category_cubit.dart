import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/products_by_category/domain/use_case/get_products_by_category_use_case.dart';
import 'package:shopping_app/feature/products_by_category/presentation/view_model/products_by_category_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductsByCategoryCubit extends Cubit<ProductsByCategoryState> {
  final GetProductsByCategoryUseCase useCase;

  ProductsByCategoryCubit(this.useCase)
      : super(ProductsByCategoryInitial());

  Future<void> getProductsByCategory(String slug) async {
    emit(ProductsByCategoryLoading());

    var result = await useCase.call(slug);

    switch (result) {
      case Success<ModelProduct>():
        final products = result.data.articles ?? [];

        if (products.isEmpty) {
          emit(ProductsByCategoryEmpty());
        } else {
          emit(ProductsByCategorySuccess(result.data));
        }

      case Error<ModelProduct>():
        emit(ProductsByCategoryError(result.messageError));
    }
  }
}