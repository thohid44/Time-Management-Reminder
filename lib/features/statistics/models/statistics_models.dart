import 'package:flutter/material.dart';

class ModuleStat {
  const ModuleStat({
    required this.label,
    required this.count,
    required this.icon,
    required this.color,
  });

  final String label;
  final int count;
  final IconData icon;
  final Color color;
}

class WeeklyActivityPoint {
  const WeeklyActivityPoint({
    required this.label,
    required this.value,
  });

  final String label;
  final double value;
}
