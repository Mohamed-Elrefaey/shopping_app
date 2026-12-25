import 'package:shopping_app/feature/home/data/model/model_producr.dart';

abstract class ProductsByCategoryState {}

class ProductsByCategoryInitial extends ProductsByCategoryState {}

class ProductsByCategoryLoading extends ProductsByCategoryState {}

class ProductsByCategorySuccess extends ProductsByCategoryState {
  final ModelProduct products;

  ProductsByCategorySuccess(this.products);
}

class ProductsByCategoryEmpty extends ProductsByCategoryState {}

class ProductsByCategoryError extends ProductsByCategoryState {
  final String message;

  ProductsByCategoryError(this.message);
}