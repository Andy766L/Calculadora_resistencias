import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resistor/features/resistor_calculator/constants/resistor_colors.dart';
import 'package:resistor/features/resistor_calculator/presentation/cubit/resistor_cubit.dart';
import 'package:resistor/features/resistor_calculator/presentation/widgets/color_selector_widget.dart';
import 'package:resistor/features/resistor_calculator/presentation/widgets/resistor_visualizer.dart';

class ResistorPage extends StatelessWidget {
  const ResistorPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Escucha el estado para reconstruir la UI
    return BlocBuilder<ResistorCubit, ResistorState>(
      builder: (context, state) {
        final cubit = context.read<ResistorCubit>();
        final result = state.result;
        
        return Scaffold(
          appBar: AppBar(
            title: const Text('Calculadora de Resistencia'),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Visualización de la Resistencia',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                // 1. Visualizador de Resistencia
                ResistorVisualizer(
                  band1: state.band1,
                  band2: state.band2,
                  multiplier: state.multiplier,
                  tolerance: state.tolerance,
                ),
                
                const SizedBox(height: 10),
                const Text(
                  'Selección de Bandas',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),

                // 2. Selectores de Color
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 1.8,
                  children: [
                    ColorSelectorWidget(
                      label: 'Banda 1 (Decena)',
                      bandName: 'band1',
                      currentValue: state.band1,
                      options: bandColors,
                      cubit: cubit,
                    ),
                    ColorSelectorWidget(
                      label: 'Banda 2 (Unidad)',
                      bandName: 'band2',
                      currentValue: state.band2,
                      options: bandColors,
                      cubit: cubit,
                    ),
                    ColorSelectorWidget(
                      label: 'Banda 3 (Multiplicador)',
                      bandName: 'multiplier',
                      currentValue: state.multiplier,
                      options: multiplierColors,
                      cubit: cubit,
                    ),
                    ColorSelectorWidget(
                      label: 'Banda 4 (Tolerancia)',
                      bandName: 'tolerance',
                      currentValue: state.tolerance,
                      options: toleranceColors,
                      cubit: cubit,
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // 3. Resultado
                if (result != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Valor Calculado',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${result.value.toStringAsFixed(2)} Ω', // Valor en Ohms
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            result.tolerance, // Tolerancia
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.grey.shade400),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
