import 'package:flutter/material.dart';

class CarItem {
  const CarItem({
    required this.name,
    required this.brand,
    required this.pricePerDay,
    required this.power,
    required this.rangeKm,
    required this.label,
    required this.startColor,
    required this.endColor,
  });

  final String name;
  final String brand;
  final int pricePerDay;
  final int power;
  final int rangeKm;
  final String label;
  final Color startColor;
  final Color endColor;

  factory CarItem.fromMap(Map<String, dynamic> map) {
    return CarItem(
      name: (map['name'] as String?)?.trim().isNotEmpty == true
          ? map['name'] as String
          : 'Unknown Model',
      brand: (map['brand'] as String?)?.trim().isNotEmpty == true
          ? map['brand'] as String
          : 'Unknown Brand',
      pricePerDay: _parseInt(map['pricePerDay']),
      power: _parseInt(map['power']),
      rangeKm: _parseInt(map['rangeKm']),
      label: (map['label'] as String?)?.trim().isNotEmpty == true
          ? map['label'] as String
          : 'Standard',
      startColor: _parseColor(map['startColor'], const Color(0xFF0B5FFF)),
      endColor: _parseColor(map['endColor'], const Color(0xFF45A5FF)),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'brand': brand,
      'pricePerDay': pricePerDay,
      'power': power,
      'rangeKm': rangeKm,
      'label': label,
      'startColor': startColor.toARGB32(),
      'endColor': endColor.toARGB32(),
    };
  }

  static int _parseInt(dynamic value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    return 0;
  }

  static Color _parseColor(dynamic value, Color fallback) {
    if (value is int) {
      return Color(value);
    }

    if (value is String) {
      final normalized = value.trim();
      if (normalized.isEmpty) {
        return fallback;
      }

      final cleaned = normalized
          .replaceFirst('#', '')
          .replaceFirst('0x', '')
          .replaceFirst('0X', '');
      final hex = cleaned.length == 6 ? 'FF$cleaned' : cleaned;
      final parsed = int.tryParse(hex, radix: 16);
      if (parsed != null) {
        return Color(parsed);
      }
    }

    return fallback;
  }
}
