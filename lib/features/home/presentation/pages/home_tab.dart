import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:car_showcase/features/home/data/data_sources/car_local_data_source.dart';
import 'package:car_showcase/features/home/data/repositories/car_repository_impl.dart';
import 'package:car_showcase/features/home/domain/usecases/get_cars_use_case.dart';
import 'package:car_showcase/features/home/presentation/cubit/home_cubit.dart';
import 'package:car_showcase/features/home/presentation/cubit/home_state.dart';
import 'package:car_showcase/features/home/presentation/widgets/car_card.dart';
import 'package:car_showcase/features/home/presentation/widgets/category_chip.dart';
import 'package:car_showcase/features/home/presentation/widgets/hero_banner.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({
    super.key,
    this.getCarsUseCase = const GetCarsUseCase(
      CarRepositoryImpl(localDataSource: CarLocalDataSource()),
    ),
  });

  final GetCarsUseCase getCarsUseCase;

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late final HomeCubit _homeCubit;

  @override
  void initState() {
    super.initState();
    _homeCubit = HomeCubit(widget.getCarsUseCase)..loadCars();
  }

  @override
  void dispose() {
    _homeCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _homeCubit,
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                  child: HeroBanner(),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: const [
                      CategoryChip(label: 'Sports', active: true),
                      CategoryChip(label: 'Electric'),
                      CategoryChip(label: 'Luxury'),
                      CategoryChip(label: 'SUV'),
                    ],
                  ),
                ),
              ),
              if (state.status == HomeStatus.loading ||
                  state.status == HomeStatus.initial)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                )
              else if (state.status == HomeStatus.failure)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: Text(
                      state.errorMessage ?? 'Could not load cars right now.',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 150),
                  sliver: SliverList.separated(
                    itemCount: state.cars.length,
                    itemBuilder: (context, index) =>
                        CarCard(item: state.cars[index]),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
