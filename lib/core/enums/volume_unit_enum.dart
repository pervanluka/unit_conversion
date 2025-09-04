import 'package:unit_conversion/core/constants/volume_constants.dart';
import 'package:unit_conversion/core/enums/measurement_system_enum.dart';

enum VolumeUnit {
  milliliter(
    symbol: VolumeConstants.milliliterSymbol,
    displayName: VolumeConstants.milliliterDisplayName,
    toMillilitersFactor: VolumeConstants.milliliterToMillilitersFactor,
    system: MeasurementSystem.metric,
    pluralName: VolumeConstants.milliliterPluralName,
  ),
  liter(
    symbol: VolumeConstants.literSymbol,
    displayName: VolumeConstants.literDisplayName,
    toMillilitersFactor: VolumeConstants.literToMillilitersFactor,
    system: MeasurementSystem.metric,
    pluralName: VolumeConstants.literPluralName,
  ),
  cup(
    symbol: VolumeConstants.cupSymbol,
    displayName: VolumeConstants.cupDisplayName,
    toMillilitersFactor: VolumeConstants.cupToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.cupPluralName,
  ),
  fluidOunce(
    symbol: VolumeConstants.fluidOunceSymbol,
    displayName: VolumeConstants.fluidOunceDisplayName,
    toMillilitersFactor: VolumeConstants.fluidOunceToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.fluidOuncePluralName,
  ),
  tablespoon(
    symbol: VolumeConstants.tablespoonSymbol,
    displayName: VolumeConstants.tablespoonDisplayName,
    toMillilitersFactor: VolumeConstants.tablespoonToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.tablespoonPluralName,
  ),
  teaspoon(
    symbol: VolumeConstants.teaspoonSymbol,
    displayName: VolumeConstants.teaspoonDisplayName,
    toMillilitersFactor: VolumeConstants.teaspoonToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.teaspoonPluralName,
  ),
  gallon(
    symbol: VolumeConstants.gallonSymbol,
    displayName: VolumeConstants.gallonDisplayName,
    toMillilitersFactor: VolumeConstants.gallonToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.gallonPluralName,
  ),
  pint(
    symbol: VolumeConstants.pintSymbol,
    displayName: VolumeConstants.pintDisplayName,
    toMillilitersFactor: VolumeConstants.pintToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.pintPluralName,
  ),
  quart(
    symbol: VolumeConstants.quartSymbol,
    displayName: VolumeConstants.quartDisplayName,
    toMillilitersFactor: VolumeConstants.quartToMillilitersFactor,
    system: MeasurementSystem.imperial,
    pluralName: VolumeConstants.quartPluralName,
  );

  const VolumeUnit({
    required this.symbol,
    required this.displayName,
    required this.toMillilitersFactor,
    required this.system,
    required this.pluralName,
  });

  final String symbol;
  final String displayName;
  final double toMillilitersFactor;
  final MeasurementSystem system;
  final String pluralName;

  String get fullDisplayName => '$displayName ($symbol)';

  bool get isMetric => system == MeasurementSystem.metric;

  bool get isImperial => system == MeasurementSystem.imperial;
}
