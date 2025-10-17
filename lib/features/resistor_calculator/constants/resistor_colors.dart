import 'package:flutter/material.dart';

const Map<String, Map<String, dynamic>> resistorColorMap = {
  'Black': {'color': Colors.black, 'band': 0, 'multiplier': 1, 'tolerance': null},
  'Brown': {'color': Colors.brown, 'band': 1, 'multiplier': 10, 'tolerance': 0.01},
  'Red': {'color': Colors.red, 'band': 2, 'multiplier': 100, 'tolerance': 0.02},
  'Orange': {'color': Colors.orange, 'band': 3, 'multiplier': 1000, 'tolerance': null},
  'Yellow': {'color': Colors.yellow, 'band': 4, 'multiplier': 10000, 'tolerance': null},
  'Green': {'color': Colors.green, 'band': 5, 'multiplier': 100000, 'tolerance': 0.005},
  'Blue': {'color': Colors.blue, 'band': 6, 'multiplier': 1000000, 'tolerance': 0.0025},
  'Violet': {'color': Colors.purple, 'band': 7, 'multiplier': 10000000, 'tolerance': 0.001},
  'Grey': {'color': Colors.grey, 'band': 8, 'multiplier': null, 'tolerance': 0.0005},
  'White': {'color': Colors.white, 'band': 9, 'multiplier': null, 'tolerance': null},
  'Gold': {'color': Color(0xFFFFD700), 'band': null, 'multiplier': 0.1, 'tolerance': 0.05},
  'Silver': {'color': Color(0xFFC0C0C0), 'band': null, 'multiplier': 0.01, 'tolerance': 0.1},
};

const List<String> bandColors = [
  'Black',
  'Brown',
  'Red',
  'Orange',
  'Yellow',
  'Green',
  'Blue',
  'Violet',
  'Grey',
  'White',
];

const List<String> multiplierColors = [
  'Black',
  'Brown',
  'Red',
  'Orange',
  'Yellow',
  'Green',
  'Blue',
  'Violet',
  'Grey',
  'White',
  'Gold',
  'Silver',
];

const List<String> toleranceColors = [
  'Brown',
  'Red',
  'Green',
  'Blue',
  'Violet',
  'Grey',
  'Gold',
  'Silver',
];