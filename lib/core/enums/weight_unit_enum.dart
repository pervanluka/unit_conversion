import 'package:unit_conversion/core/constants/weight_constants.dart';
import 'package:unit_conversion/core/enums/measurement_system_enum.dart';

enum WeightUnit {
  gram(
    symbol: WeightConstants.gramSymbol,
    displayName: WeightConstants.gramDisplayName,
    toGramsFactor: WeightConstants.gramToGramsFactor,
    system: MeasurementSystem.metric,
    pluralName: WeightConstants.gramPluralName,
  ),
  kilogram(
    symbol: WeightConstants.kilogramSymbol,
    displayName: WeightConstants.kilogramDisplayName,
    toGramsFactor: WeightConstants.kilogramToGramsFactor,
    system: MeasurementSystem.metric,
    pluralName: WeightConstants.kilogramPluralName,
  ),
  ounce(
    symbol: WeightConstants.ounceSymbol,
    displayName: WeightConstants.ounceDisplayName,
    toGramsFactor: WeightConstants.ounceToGramsFactor,
    system: MeasurementSystem.imperial,
    pluralName: WeightConstants.ouncePluralName,
  ),
  pound(
    symbol: WeightConstants.poundSymbol,
    displayName: WeightConstants.poundDisplayName,
    toGramsFactor: WeightConstants.poundToGramsFactor,
    system: MeasurementSystem.imperial,
    pluralName: WeightConstants.poundPluralName,
  ),
  stone(
    symbol: WeightConstants.stoneSymbol,
    displayName: WeightConstants.stoneDisplayName,
    toGramsFactor: WeightConstants.stoneToGramsFactor,
    system: MeasurementSystem.imperial,
    pluralName: WeightConstants.stonePluralName,
  );

  const WeightUnit({
    required this.symbol,
    required this.displayName,
    required this.toGramsFactor,
    required this.system,
    required this.pluralName,
  });

  final String symbol;
  final String displayName;
  final double toGramsFactor;
  final MeasurementSystem system;
  final String pluralName;

  String get fullDisplayName => '$displayName ($symbol)';

  bool get isMetric => system == MeasurementSystem.metric;

  bool get isImperial => system == MeasurementSystem.imperial;
}
