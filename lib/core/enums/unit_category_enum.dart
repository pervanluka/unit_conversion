import 'package:unit_conversion/core/constants/app_constants.dart';

enum UnitCategory {
  volume(AppConstants.volume),
  weight(AppConstants.weight);

  const UnitCategory(this.displayName);
  final String displayName;
}
