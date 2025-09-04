import 'package:equatable/equatable.dart';
import 'package:unit_conversion/core/enums/measurement_system_enum.dart';
import 'package:unit_conversion/core/enums/unit_category_enum.dart';
import 'package:unit_conversion/core/enums/volume_unit_enum.dart';
import 'package:unit_conversion/core/enums/weight_unit_enum.dart';

sealed class MeasurementUnit extends Equatable {
  const MeasurementUnit();

  String get symbol;
  String get displayName;
  MeasurementSystem get system;
  UnitCategory get category;

  bool get isMetric => system == MeasurementSystem.metric;
  bool get isImperial => system == MeasurementSystem.imperial;
}

class VolumeUnitWrapper extends MeasurementUnit {
  const VolumeUnitWrapper({required this.unit});
  final VolumeUnit unit;

  @override
  String get symbol => unit.symbol;

  @override
  String get displayName => unit.displayName;

  @override
  MeasurementSystem get system => unit.system;

  @override
  UnitCategory get category => UnitCategory.volume;

  @override
  List<Object?> get props => [unit];
}

class WeightUnitWrapper extends MeasurementUnit {
  const WeightUnitWrapper({required this.unit});
  final WeightUnit unit;

  @override
  String get symbol => unit.symbol;

  @override
  String get displayName => unit.displayName;

  @override
  MeasurementSystem get system => unit.system;

  @override
  UnitCategory get category => UnitCategory.weight;

  @override
  List<Object?> get props => [unit];
}
