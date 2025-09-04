import '../core/constants/app_constants.dart';
import '../core/enums/measurement_unit.dart';
import '../data/models/ingredient.dart';

class Validators {
  Validators._();

  static double validateQuantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      throw AppConstants.quantityRequired;
    }

    final quantity = double.tryParse(value.trim());
    if (quantity == null) {
      throw AppConstants.quantityInvalidNumber;
    }

    if (quantity <= 0) {
      throw AppConstants.quantityMustBePositive;
    }

    return quantity;
  }

  static MeasurementUnit validateUnit(MeasurementUnit? value) {
    if (value == null) {
      throw AppConstants.unitRequired;
    }

    return value;
  }

  static String validateIngredientName(String? value) {
    if (value == null || value.trim().isEmpty) {
      throw AppConstants.ingredientNameRequired;
    }

    final name = value.trim();
    if (name.length < 2) {
      throw AppConstants.ingredientNameTooShort;
    }

    return name;
  }

  static Ingredient validateIngredient({
    required String? quantity,
    required MeasurementUnit? unit,
    required String? name,
  }) {
    final validQuantity = validateQuantity(quantity);
    final validUnit = validateUnit(unit);
    final validName = validateIngredientName(name);

    return Ingredient(quantity: validQuantity, unit: validUnit, name: validName);
  }
}
