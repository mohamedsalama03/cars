import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:car_showcase/features/home/domain/usecases/get_cars_use_case.dart';
import 'package:car_showcase/features/home/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getCarsUseCase) : super(const HomeState());

  final GetCarsUseCase _getCarsUseCase;

  Future<void> loadCars() async {
    emit(state.copyWith(status: HomeStatus.loading, errorMessage: null));

    try {
      final cars = await _getCarsUseCase();
      emit(state.copyWith(status: HomeStatus.success, cars: cars));
    } catch (_) {
      emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: 'Could not load cars right now.',
        ),
      );
    }
  }
}
