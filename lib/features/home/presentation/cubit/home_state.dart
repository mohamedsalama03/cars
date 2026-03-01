import 'package:car_showcase/core/models/car_item.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState {
  const HomeState({
    this.status = HomeStatus.initial,
    this.cars = const [],
    this.errorMessage,
  });

  final HomeStatus status;
  final List<CarItem> cars;
  final String? errorMessage;

  HomeState copyWith({
    HomeStatus? status,
    List<CarItem>? cars,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      cars: cars ?? this.cars,
      errorMessage: errorMessage,
    );
  }
}
