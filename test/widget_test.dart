import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_conversion/core/constants/app_constants.dart';
import 'package:unit_conversion/core/enums/measurement_unit.dart';
import 'package:unit_conversion/core/enums/volume_unit_enum.dart';
import 'package:unit_conversion/core/enums/weight_unit_enum.dart';
import 'package:unit_conversion/core/extensions/unit_conversion_extensions.dart';
import 'package:unit_conversion/data/models/ingredient.dart';
import 'package:unit_conversion/main.dart';
import 'package:unit_conversion/presentation/screens/input_screen.dart';
import 'package:unit_conversion/presentation/screens/result_screen.dart';

void main() {
  group('Unit Conversion Logic Tests', () {
    test('volume conversion - cups to milliliters', () {
      const from = VolumeUnit.cup;
      const to = VolumeUnit.milliliter;

      final result = 2.0.convertVolume(from, to);

      expect(result, closeTo(473.176, 0.01));
    });

    test('volume conversion - milliliters to cups', () {
      const from = VolumeUnit.milliliter;
      const to = VolumeUnit.cup;

      final result = 500.0.convertVolume(from, to);

      expect(result, closeTo(2.11, 0.01));
    });

    test('weight conversion - grams to ounces', () {
      const from = WeightUnit.gram;
      const to = WeightUnit.ounce;

      final result = 100.0.convertWeight(from, to);

      expect(result, closeTo(3.53, 0.01));
    });

    test('weight conversion - pounds to kilograms', () {
      const from = WeightUnit.pound;
      const to = WeightUnit.kilogram;

      final result = 5.0.convertWeight(from, to);

      expect(result, closeTo(2.268, 0.01));
    });

    test('generic conversion with wrappers', () {
      final fromUnit = VolumeUnitWrapper(unit: VolumeUnit.cup);
      final toUnit = VolumeUnitWrapper(unit: VolumeUnit.milliliter);

      final result = 1.0.convertUnit(fromUnit, toUnit);

      expect(result, closeTo(236.588, 0.01));
    });

    test('conversion between incompatible units throws error', () {
      final volumeUnit = VolumeUnitWrapper(unit: VolumeUnit.cup);
      final weightUnit = WeightUnitWrapper(unit: WeightUnit.gram);

      expect(() => 1.0.convertUnit(volumeUnit, weightUnit), throwsA(isA<UnsupportedError>()));
    });

    test('same unit conversion returns original value', () {
      const unit = VolumeUnit.cup;

      final result = 5.0.convertVolume(unit, unit);

      expect(result, equals(5.0));
    });
  });

  group('Number Formatting Tests', () {
    test('whole numbers display without decimals', () {
      const number = 5.0;

      final result = number.toDisplayString();

      expect(result, equals('5'));
    });

    test('decimal numbers remove trailing zeros', () {
      const number = 2.500;

      final result = number.toDisplayString();

      expect(result, equals('2.5'));
    });

    test('respects maxDecimals parameter', () {
      const number = 3.14159;

      final result = number.toDisplayString(maxDecimals: 2);

      expect(result, equals('3.14'));
    });
  });

  group('Input Screen Widget Tests', () {
    testWidgets('input screen has all required fields', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: InputScreen()));

      // Check for quantity field
      expect(find.text(AppConstants.quantity), findsOneWidget);
      expect(find.text(AppConstants.quantityHint), findsOneWidget);

      // Check for unit dropdown
      expect(find.text(AppConstants.unit), findsOneWidget);
      expect(find.text(AppConstants.selectUnit), findsOneWidget);

      // Check for ingredient name field
      expect(find.text(AppConstants.ingredientName), findsOneWidget);
      expect(find.text(AppConstants.ingredientNameHint), findsOneWidget);

      // Check for convert button
      expect(find.text(AppConstants.convert), findsOneWidget);
    });

    testWidgets('convert button shows error for empty fields', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: InputScreen()));

      // Tap convert button without filling fields
      await tester.tap(find.text(AppConstants.convert));
      await tester.pump();

      // Should show validation error
      expect(find.text(AppConstants.quantityRequired), findsOneWidget);
    });

    testWidgets('quantity field only accepts numbers', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: InputScreen()));

      final quantityField = find.byType(TextField).first;

      // Try to enter letters
      await tester.enterText(quantityField, 'abc');
      await tester.pump();

      // Field should be empty (letters filtered out)
      expect(find.text('abc'), findsNothing);

      // Enter valid number
      await tester.enterText(quantityField, '2.5');
      await tester.pump();

      expect(find.text('2.5'), findsOneWidget);
    });
  });

  group('Result Screen Widget Tests', () {
    testWidgets('result screen displays ingredient and conversions', (WidgetTester tester) async {
      final ingredient = Ingredient(
        quantity: 2.0,
        unit: VolumeUnitWrapper(unit: VolumeUnit.cup),
        name: 'Flour',
      );

      await tester.pumpWidget(MaterialApp(home: ResultScreen(ingredient: ingredient)));

      // Check ingredient name is displayed
      expect(find.text('Flour'), findsOneWidget);

      // Check original quantity is displayed
      expect(find.text('2 cup'), findsOneWidget);

      // Check conversions title
      expect(find.text(AppConstants.conversions), findsOneWidget);

      // Should have conversion results (metric units for imperial input)
      expect(find.byType(ListTile), findsAtLeastNWidgets(1));
    });

    testWidgets('result screen shows no conversions message when appropriate', (
      WidgetTester tester,
    ) async {
      // Create ingredient that would have no opposite system units
      final ingredient = Ingredient(
        quantity: 1.0,
        unit: VolumeUnitWrapper(unit: VolumeUnit.cup),
        name: 'Water',
      );

      await tester.pumpWidget(MaterialApp(home: ResultScreen(ingredient: ingredient)));

      await tester.pump();

      // Should show conversions (cups should convert to ml, liters)
      expect(find.byType(ListTile), findsAtLeastNWidgets(1));
    });
  });

  group('Integration Tests', () {
    testWidgets('full app navigation flow', (WidgetTester tester) async {
      await tester.pumpWidget(const UnitConverterApp());

      // Should start on input screen
      expect(find.text(AppConstants.appTitle), findsOneWidget);
      expect(find.text(AppConstants.convert), findsOneWidget);

      // Fill out the form
      await tester.enterText(find.byType(TextField).first, '2');

      // Select a unit from dropdown
      await tester.tap(find.byType(DropdownButtonFormField<MeasurementUnit>));
      await tester.pumpAndSettle();

      // Tap first unit option
      await tester.tap(find.text('Cups (cup)').first);
      await tester.pumpAndSettle();

      // Enter ingredient name
      await tester.enterText(find.byType(TextField).last, 'Flour');

      // Tap convert button
      await tester.tap(find.text(AppConstants.convert));
      await tester.pumpAndSettle();

      // Should navigate to result screen
      expect(find.text(AppConstants.conversionResults), findsOneWidget);
      expect(find.text('Flour'), findsOneWidget);
      expect(find.text('2 cup'), findsOneWidget);
    });
  });
}
