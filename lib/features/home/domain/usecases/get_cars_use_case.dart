import 'package:car_showcase/core/models/car_item.dart';
import 'package:car_showcase/features/home/domain/repositories/car_repository.dart';

class GetCarsUseCase {
  const GetCarsUseCase(this._repository);

  final CarRepository _repository;

  Future<List<CarItem>> call() {
    return _repository.getCars();
  }
}
