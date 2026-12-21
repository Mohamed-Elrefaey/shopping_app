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
