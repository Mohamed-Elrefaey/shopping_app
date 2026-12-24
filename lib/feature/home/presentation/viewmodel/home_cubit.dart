import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/core/networking/result_api.dart';
import 'package:shopping_app/feature/home/data/model/model_category.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/home/data/repo/repo/home_repo_imp.dart';
import 'package:shopping_app/feature/home/presentation/viewmodel/home_cubit_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.homeRepoInstance) : super(HomeInitial());
  final HomeRepoImp homeRepoInstance;
  Future<void> _getProduct(String? categorySlug) async {
    emit(HomeLoading());
    var result = await homeRepoInstance.getProduct(categorySlug);
    switch (result) {
      case Success<ModelProduct>():
        emit(HomeSuccess(result.data.articles ?? []));
      case Error<ModelProduct>():
        emit(HomeError(result.messageError));
    }
  }

  Future<void> _getCategory() async {
    emit(CategoryLoading());
    var result = await homeRepoInstance.getCategorys();
    switch (result) {
      case Success<ModelCategory>():
        emit(CategorySuccess(result.data.category ?? []));
      case Error<ModelCategory>():
        emit(CategoryError(result.messageError));
    }
  }

  Future<void> intent(HomeIntent intent) async {
    switch (intent) {
      case GetProductIntent():
        await _getProduct(intent.categorySlug);
      case GetCategoryIntent():
        await _getCategory();
    }
  }
}

sealed class HomeIntent {}

class GetProductIntent extends HomeIntent {
  GetProductIntent({this.categorySlug});
  final String? categorySlug;
}

class GetCategoryIntent extends HomeIntent {}
