import 'package:equatable/equatable.dart';
import '../../core/enums/measurement_unit.dart';

class Ingredient extends Equatable {
  final double quantity;
  final MeasurementUnit unit;
  final String name;

  const Ingredient({required this.quantity, required this.unit, required this.name});

  @override
  List<Object?> get props => [quantity, unit, name];
}
