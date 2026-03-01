import 'package:car_showcase/core/models/car_item.dart';
import 'package:car_showcase/features/home/data/data_sources/car_local_data_source.dart';
import 'package:car_showcase/features/home/data/data_sources/car_remote_data_source.dart';
import 'package:car_showcase/features/home/domain/repositories/car_repository.dart';

class CarRepositoryImpl extends CarRepository {
  const CarRepositoryImpl({
    required CarLocalDataSource localDataSource,
    CarRemoteDataSource? remoteDataSource,
  }) : _localDataSource = localDataSource,
       _remoteDataSource = remoteDataSource;

  final CarLocalDataSource _localDataSource;
  final CarRemoteDataSource? _remoteDataSource;

  @override
  Future<List<CarItem>> getCars() async {
    final localCars = await _localDataSource.fetchCars();

    if (_remoteDataSource != null) {
      try {
        final remoteCars = await _remoteDataSource.fetchCars();
        if (remoteCars.isNotEmpty) {
          return remoteCars;
        }

        await _remoteDataSource.seedCarsIfEmpty(localCars);
        return localCars;
      } catch (_) {
        // Fallback to local seed data.
      }
    }

    return localCars;
  }
}
