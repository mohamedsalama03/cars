import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.label, this.active = false});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: FilterChip(
        selected: active,
        onSelected: (_) {},
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFFE6EEFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        labelStyle: TextStyle(
          color: active ? const Color(0xFF0B5FFF) : const Color(0xFF344054),
          fontWeight: FontWeight.w600,
        ),
        label: Text(label),
      ),
    );
  }
}
