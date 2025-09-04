import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

import '../../core/constants/app_route.dart';
import '../../core/enums/measurement_unit.dart';
import '../../core/enums/helper/measurement_unit_helper.dart';
import '../../utils/validators.dart';
import '../../core/constants/app_constants.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final _quantityController = TextEditingController();
  final _nameController = TextEditingController();
  MeasurementUnit? _selectedUnit;

  @override
  void dispose() {
    _quantityController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _quantityController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
              decoration: const InputDecoration(
                labelText: AppConstants.quantity,
                hintText: AppConstants.quantityHint,
                border: OutlineInputBorder(),
              ),
            ),

            const Gap(16),

            DropdownButtonFormField<MeasurementUnit>(
              initialValue: _selectedUnit,
              onChanged: (value) => setState(() => _selectedUnit = value),
              decoration: const InputDecoration(
                labelText: AppConstants.unit,
                border: OutlineInputBorder(),
              ),
              hint: const Text(AppConstants.selectUnit),
              items: MeasurementUnitHelper.allUnits.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text('${unit.displayName} (${unit.symbol})'),
                );
              }).toList(),
            ),

            const Gap(16),

            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: AppConstants.ingredientName,
                hintText: AppConstants.ingredientNameHint,
                border: OutlineInputBorder(),
              ),
            ),

            const Gap(32),

            ElevatedButton(onPressed: _onConvertPressed, child: const Text(AppConstants.convert)),
          ],
        ),
      ),
    );
  }

  void _onConvertPressed() {
    try {
      final ingredient = Validators.validateIngredient(
        quantity: _quantityController.text,
        unit: _selectedUnit,
        name: _nameController.text,
      );

      Navigator.pushNamed(context, AppRoute.resultRoute, arguments: ingredient);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString()), backgroundColor: Colors.red));
    }
  }
}
