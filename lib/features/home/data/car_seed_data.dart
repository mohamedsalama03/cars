import 'package:flutter/material.dart';

import 'package:car_showcase/core/models/car_item.dart';

const List<CarItem> carSeedData = [
  CarItem(
    name: 'Taycan Turbo',
    brand: 'Porsche',
    pricePerDay: 380,
    power: 680,
    rangeKm: 505,
    label: 'Electric',
    startColor: Color(0xFF0B5FFF),
    endColor: Color(0xFF45A5FF),
  ),
  CarItem(
    name: 'AMG GT 63',
    brand: 'Mercedes',
    pricePerDay: 420,
    power: 630,
    rangeKm: 430,
    label: 'Performance',
    startColor: Color(0xFFFF6A00),
    endColor: Color(0xFFFFA64D),
  ),
  CarItem(
    name: 'RS e-tron GT',
    brand: 'Audi',
    pricePerDay: 350,
    power: 598,
    rangeKm: 488,
    label: 'Executive',
    startColor: Color(0xFF18A07A),
    endColor: Color(0xFF62D9B8),
  ),
];
