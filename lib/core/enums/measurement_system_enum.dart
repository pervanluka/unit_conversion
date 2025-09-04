import 'package:unit_conversion/core/constants/app_constants.dart';

enum MeasurementSystem {
  metric(AppConstants.metric),
  imperial(AppConstants.imperial);

  const MeasurementSystem(this.displayName);
  final String displayName;
}
