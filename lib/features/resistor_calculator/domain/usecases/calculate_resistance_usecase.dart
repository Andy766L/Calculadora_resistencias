import 'package:resistor/features/resistor_calculator/constants/resistor_colors.dart';

// Clase que envuelve el resultado del cálculo
class ResistanceResult {
  final double value;
  final String tolerance;

  const ResistanceResult({required this.value, required this.tolerance});
}

// Clase para manejar la lógica de cálculo de la resistencia (Capa de Dominio)
class CalculateResistanceUseCase {
  ResistanceResult execute(
    String band1,
    String band2,
    String multiplier,
    String tolerance,
  ) {
    // 1. Obtener los valores numéricos de las bandas
    final band1Value = resistorColorMap[band1]!['band'] as int;
    final band2Value = resistorColorMap[band2]!['band'] as int;
    final multiplierValue = resistorColorMap[multiplier]!['multiplier'] as num;
    final toleranceValue = resistorColorMap[tolerance]!['tolerance'] as double? ?? 0.0;

    // 2. Calcular el valor significativo (band1 * 10 + band2)
    final significantValue = (band1Value * 10) + band2Value;

    // 3. Calcular la resistencia total (Valor significativo * Multiplicador)
    final resistanceOhms = significantValue * multiplierValue;

    // 4. Formatear la tolerancia a porcentaje (ej: 0.05 -> ±5%)
    final toleranceString = '±${(toleranceValue * 100).toStringAsFixed(2)}%';

    return ResistanceResult(
      value: resistanceOhms.toDouble(),
      tolerance: toleranceString,
    );
  }
}
