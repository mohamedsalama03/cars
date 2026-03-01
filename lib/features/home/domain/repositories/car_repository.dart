import 'package:car_showcase/core/models/car_item.dart';

abstract class CarRepository {
  const CarRepository();

  Future<List<CarItem>> getCars();
}
