import 'package:unit_conversion/core/enums/measurement_system_enum.dart';
import 'package:unit_conversion/core/enums/unit_category_enum.dart';

import '../enums/measurement_unit.dart';
import '../enums/volume_unit_enum.dart';
import '../enums/weight_unit_enum.dart';

extension UnitConversionExtensions on double {
  double convertVolume(VolumeUnit from, VolumeUnit to) {
    if (from == to) return this;

    final inMilliliters = this * from.toMillilitersFactor;
    return inMilliliters / to.toMillilitersFactor;
  }

  double convertWeight(WeightUnit from, WeightUnit to) {
    if (from == to) return this;

    final inGrams = this * from.toGramsFactor;
    return inGrams / to.toGramsFactor;
  }

  double convertUnit(MeasurementUnit from, MeasurementUnit to) {
    if (from.category != to.category) {
      throw UnsupportedError(
        'Cannot convert between ${from.category.displayName.toLowerCase()} '
        'and ${to.category.displayName.toLowerCase()} units',
      );
    }

    switch (from.category) {
      case UnitCategory.volume:
        if (from is VolumeUnitWrapper && to is VolumeUnitWrapper) {
          return convertVolume(from.unit, to.unit);
        }
        break;
      case UnitCategory.weight:
        if (from is WeightUnitWrapper && to is WeightUnitWrapper) {
          return convertWeight(from.unit, to.unit);
        }
        break;
    }

    throw UnsupportedError('Invalid unit conversion');
  }
}

extension NumberFormatting on double {
  String toDisplayString({int maxDecimals = 3}) {
    if (this == roundToDouble()) {
      return toInt().toString();
    }

    final formatted = toStringAsFixed(maxDecimals);
    return formatted.replaceAll(RegExp(r'\.?0+$'), '');
  }
}

extension MeasurementUnitExtensions on MeasurementUnit {
  List<MeasurementUnit> get compatibleUnits {
    switch (category) {
      case UnitCategory.volume:
        return VolumeUnit.values.map((unit) => VolumeUnitWrapper(unit: unit)).toList();
      case UnitCategory.weight:
        return WeightUnit.values.map((unit) => WeightUnitWrapper(unit: unit)).toList();
    }
  }

  List<MeasurementUnit> get oppositeSystemUnits {
    final oppositeSystem = isMetric ? MeasurementSystem.imperial : MeasurementSystem.metric;

    return compatibleUnits.where((unit) => unit.system == oppositeSystem).toList();
  }
}
