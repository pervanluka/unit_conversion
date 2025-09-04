import 'package:unit_conversion/core/enums/measurement_unit.dart';
import 'package:unit_conversion/core/enums/volume_unit_enum.dart';
import 'package:unit_conversion/core/enums/weight_unit_enum.dart';

class MeasurementUnitHelper {
  MeasurementUnitHelper._();

  static List<MeasurementUnit> get allUnits => [
    ...VolumeUnit.values.map((unit) => VolumeUnitWrapper(unit: unit)),
    ...WeightUnit.values.map((unit) => WeightUnitWrapper(unit: unit)),
  ];
}
