import 'package:shopping_app/feature/home/data/model/model_category.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';

sealed class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<Articles> data;
  HomeSuccess(this.data);
}

class HomeError extends HomeState {
  final String errormessage;
  HomeError(this.errormessage);
}

class CategoryLoading extends HomeState {}

class CategorySuccess extends HomeState {
  final List<Categorys> categories;
  CategorySuccess(this.categories);
}

class CategoryError extends HomeState {
  final String errormessage;
  CategoryError(this.errormessage);
}
