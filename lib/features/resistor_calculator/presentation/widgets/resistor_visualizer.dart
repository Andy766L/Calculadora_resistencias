
import 'package:flutter/material.dart';
import 'package:resistor/features/resistor_calculator/constants/resistor_colors.dart';

class ResistorVisualizer extends StatelessWidget {
  final String band1;
  final String band2;
  final String multiplier;
  final String tolerance;

  const ResistorVisualizer({
    super.key,
    required this.band1,
    required this.band2,
    required this.multiplier,
    required this.tolerance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildBand(resistorColorMap[band1]!['color'] as Color),
          _buildBand(resistorColorMap[band2]!['color'] as Color),
          _buildBand(resistorColorMap[multiplier]!['color'] as Color),
          const SizedBox(width: 20),
          _buildBand(resistorColorMap[tolerance]!['color'] as Color),
        ],
      ),
    );
  }

  Widget _buildBand(Color color) {
    return Container(
      width: 20,
      height: 60,
      color: color,
    );
  }
}
