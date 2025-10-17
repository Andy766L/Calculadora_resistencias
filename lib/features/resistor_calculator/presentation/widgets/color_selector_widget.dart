import 'package:flutter/material.dart';
import 'package:resistor/features/resistor_calculator/constants/resistor_colors.dart';
import 'package:resistor/features/resistor_calculator/presentation/cubit/resistor_cubit.dart';

// Widget modular para la selección de color de una banda
class ColorSelectorWidget extends StatelessWidget {
  final String label;
  final String bandName;
  final String currentValue;
  final List<String> options;
  final ResistorCubit cubit;

  const ColorSelectorWidget({
    super.key,
    required this.label,
    required this.bandName,
    required this.currentValue,
    required this.options,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).inputDecorationTheme.fillColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: currentValue,
                icon: const Icon(Icons.arrow_drop_down),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    cubit.updateBand(bandName, newValue);
                  }
                },
                items: options.map<DropdownMenuItem<String>>((String value) {
                  final colorData = resistorColorMap[value];
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Row(
                      children: [
                        // Pequeño indicador de color
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: (colorData!['color'] as Color?) ?? Colors.transparent,
                            border: Border.all(
                              color: value == 'Blanco' ? Colors.grey.shade600 : Colors.transparent,
                              width: 1.5
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          value,
                          style: TextStyle(
                              color: value == 'Negro' && Theme.of(context).brightness == Brightness.dark 
                                  ? Colors.grey.shade300 
                                  : null),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
