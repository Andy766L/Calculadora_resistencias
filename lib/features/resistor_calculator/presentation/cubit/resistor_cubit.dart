import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:resistor/features/resistor_calculator/domain/usecases/calculate_resistance_usecase.dart';
import 'package:resistor/features/resistor_calculator/constants/resistor_colors.dart';

// ----------------------------------------------------
// STATE DEFINITION
// ----------------------------------------------------
@immutable
class ResistorState {
  // Estados para las 4 bandas
  final String band1; 
  final String band2; 
  final String multiplier; 
  final String tolerance; 

  final ResistanceResult? result;

  const ResistorState({
    required this.band1,
    required this.band2,
    required this.multiplier,
    required this.tolerance,
    this.result,
  });

  // Estado inicial con colores por defecto
  factory ResistorState.initial() {
    // Usamos los primeros colores válidos de cada lista
    return ResistorState(
      band1: bandColors[0], 
      band2: bandColors[0], 
      multiplier: multiplierColors[0], 
      tolerance: toleranceColors[0], 
      result: null,
    );
  }

  ResistorState copyWith({
    String? band1,
    String? band2,
    String? multiplier,
    String? tolerance,
    ResistanceResult? result,
  }) {
    return ResistorState(
      band1: band1 ?? this.band1,
      band2: band2 ?? this.band2,
      multiplier: multiplier ?? this.multiplier,
      tolerance: tolerance ?? this.tolerance,
      result: result, // Permite nulo si se pasa explícitamente null
    );
  }
}

// ----------------------------------------------------
// CUBIT IMPLEMENTATION
// ----------------------------------------------------
class ResistorCubit extends Cubit<ResistorState> {
  final CalculateResistanceUseCase _calculateResistanceUseCase;

  ResistorCubit({required CalculateResistanceUseCase calculateResistanceUseCase})
      : _calculateResistanceUseCase = calculateResistanceUseCase,
        super(ResistorState.initial()) {
          // Calculamos el valor inicial al crear el Cubit para mostrar un resultado inmediatamente
          calculateResistance();
        }

  // Método para actualizar cualquiera de las cuatro bandas
  void updateBand(String bandName, String color) {
    ResistorState newState;
    switch (bandName) {
      case 'band1':
        newState = state.copyWith(band1: color);
        break;
      case 'band2':
        newState = state.copyWith(band2: color);
        break;
      case 'multiplier':
        newState = state.copyWith(multiplier: color);
        break;
      case 'tolerance':
        newState = state.copyWith(tolerance: color);
        break;
      default:
        return;
    }
    // Emitimos el nuevo estado y recalculamos
    emit(newState);
    calculateResistance();
  }

  // Llama al UseCase para realizar el cálculo
  void calculateResistance() {
    try {
      final result = _calculateResistanceUseCase.execute(
        state.band1,
        state.band2,
        state.multiplier,
        state.tolerance,
      );
      // Emitimos el resultado
      emit(state.copyWith(result: result));
    } catch (e) {
      emit(state.copyWith(result: null));
    }
  }
}
