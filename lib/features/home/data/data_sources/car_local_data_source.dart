import 'package:car_showcase/core/models/car_item.dart';
import 'package:car_showcase/features/home/data/car_seed_data.dart';

class CarLocalDataSource {
  const CarLocalDataSource();

  Future<List<CarItem>> fetchCars() async {
    return List<CarItem>.from(carSeedData, growable: false);
  }
}
