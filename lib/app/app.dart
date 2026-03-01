import 'package:flutter/material.dart';

import 'package:car_showcase/app/theme/app_theme.dart';
import 'package:car_showcase/features/navigation/presentation/pages/car_showcase_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Showcase',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const CarShowcasePage(),
    );
  }
}
