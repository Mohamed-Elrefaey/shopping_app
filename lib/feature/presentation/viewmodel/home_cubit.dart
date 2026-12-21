import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/feature/home/data/api/api_result.dart';
import 'package:shopping_app/feature/home/data/model/model_producr.dart';
import 'package:shopping_app/feature/presentation/viewmodel/home_cubit_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
}
