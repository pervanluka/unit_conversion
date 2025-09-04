import 'package:equatable/equatable.dart';
import '../../core/enums/measurement_unit.dart';

class ConversionResult extends Equatable {
  final double convertedQuantity;
  final MeasurementUnit convertedUnit;

  const ConversionResult({required this.convertedQuantity, required this.convertedUnit});

  @override
  List<Object?> get props => [convertedQuantity, convertedUnit];
}
