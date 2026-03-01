import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:car_showcase/features/home/data/data_sources/car_local_data_source.dart';
import 'package:car_showcase/features/home/data/data_sources/car_remote_data_source.dart';
import 'package:car_showcase/features/home/data/repositories/car_repository_impl.dart';
import 'package:car_showcase/features/home/domain/usecases/get_cars_use_case.dart';
import 'package:car_showcase/features/home/presentation/pages/home_tab.dart';
import 'package:car_showcase/features/navigation/domain/nav_item_data.dart';
import 'package:car_showcase/features/navigation/presentation/widgets/curved_notched_nav_bar.dart';
import 'package:car_showcase/features/navigation/presentation/widgets/quick_action_tile.dart';
import 'package:car_showcase/features/shared/presentation/pages/placeholder_tab.dart';

class CarShowcasePage extends StatefulWidget {
  const CarShowcasePage({super.key});

  @override
  State<CarShowcasePage> createState() => _CarShowcasePageState();
}

class _CarShowcasePageState extends State<CarShowcasePage> {
  int _currentIndex = 0;
  late final GetCarsUseCase _getCarsUseCase;

  static const List<NavItemData> _items = [
    NavItemData(icon: Icons.dashboard_customize_rounded, label: 'Home'),
    NavItemData(icon: Icons.explore_rounded, label: 'Explore'),
    NavItemData(icon: Icons.favorite_rounded, label: 'Saved'),
    NavItemData(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  void initState() {
    super.initState();

    final localDataSource = const CarLocalDataSource();
    final hasFirebaseApp = Firebase.apps.isNotEmpty;
    final remoteDataSource = hasFirebaseApp
        ? CarRemoteDataSource(firestore: FirebaseFirestore.instance)
        : null;

    _getCarsUseCase = GetCarsUseCase(
      CarRepositoryImpl(
        localDataSource: localDataSource,
        remoteDataSource: remoteDataSource,
      ),
    );
  }

  void _openQuickActions() {
    final messenger = ScaffoldMessenger.of(context);
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: const Color(0xFF0C1C40),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              QuickActionTile(
                icon: Icons.event_available_rounded,
                title: 'Book a Test Drive',
                subtitle: 'Schedule your visit in less than one minute',
                onTap: () {
                  Navigator.of(context).pop();
                  messenger.showSnackBar(
                    const SnackBar(content: Text('Test drive request started')),
                  );
                },
              ),
              const SizedBox(height: 8),
              QuickActionTile(
                icon: Icons.compare_arrows_rounded,
                title: 'Compare Cars',
                subtitle: 'Pick two models and view side by side specs',
                onTap: () {
                  Navigator.of(context).pop();
                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text('Comparison mode coming next'),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              QuickActionTile(
                icon: Icons.tune_rounded,
                title: 'Smart Filters',
                subtitle: 'Open explore tab with advanced filtering',
                onTap: () {
                  Navigator.of(context).pop();
                  setState(() => _currentIndex = 1);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeTab(getCarsUseCase: _getCarsUseCase),
      const PlaceholderTab(
        title: 'Explore Cars',
        subtitle: 'Smart filters and recommendations will appear here.',
        icon: Icons.explore_rounded,
        accent: Color(0xFF0B5FFF),
      ),
      const PlaceholderTab(
        title: 'Saved Garage',
        subtitle: 'Your shortlisted cars and custom alerts.',
        icon: Icons.favorite_rounded,
        accent: Color(0xFFFF6A00),
      ),
      const PlaceholderTab(
        title: 'Your Profile',
        subtitle: 'Preferences, bookings, and account settings.',
        icon: Icons.person_rounded,
        accent: Color(0xFF18A07A),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _currentIndex, children: tabs),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Color(0x66004FCB),
              blurRadius: 20,
              spreadRadius: 2,
              offset: Offset(0, 9),
            ),
          ],
        ),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFFFF9F43), Color(0xFFFF6908)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.95),
              width: 4,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _openQuickActions,
              child: const Center(
                child: Icon(Icons.add_rounded, size: 34, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: CurvedNotchedNavBar(
        currentIndex: _currentIndex,
        items: _items,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
