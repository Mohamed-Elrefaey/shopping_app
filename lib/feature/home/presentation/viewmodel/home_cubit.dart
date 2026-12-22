import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_app/feature/home/presentation/viewmodel/home_cubit_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
}
