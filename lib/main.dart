import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resistor/core/theme/theme_config.dart';
import 'package:resistor/features/resistor_calculator/domain/usecases/calculate_resistance_usecase.dart';
import 'package:resistor/features/resistor_calculator/presentation/cubit/resistor_cubit.dart';
import 'package:resistor/features/resistor_calculator/presentation/pages/resistor_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Instanciamos la dependencia de Dominio (UseCase)
    final calculateResistanceUseCase = CalculateResistanceUseCase();

    // 2. Usamos AppTheme.setup para aplicar el tema y ocultar el debug banner
    return AppTheme.setup(
      // 3. Inyectamos el Cubit en el árbol de widgets
      child: BlocProvider(
        // Le pasamos el UseCase al Cubit (Inyección de Dependencias manual)
        create: (context) => ResistorCubit(calculateResistanceUseCase: calculateResistanceUseCase),
        child: const ResistorPage(),
      ),
    );
  }
}
