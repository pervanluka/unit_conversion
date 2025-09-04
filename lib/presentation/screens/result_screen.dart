import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:unit_conversion/core/constants/app_constants.dart';
import '../../core/extensions/unit_conversion_extensions.dart';
import '../../data/models/ingredient.dart';
import '../../data/models/conversion_result.dart';

class ResultScreen extends StatefulWidget {
  final Ingredient ingredient;

  const ResultScreen({super.key, required this.ingredient});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  List<ConversionResult> _conversions = [];

  @override
  void initState() {
    super.initState();
    _calculateConversions();
  }

  void _calculateConversions() {
    final suggestedUnits = widget.ingredient.unit.oppositeSystemUnits;

    _conversions = suggestedUnits
        .map((targetUnit) {
          try {
            final convertedQuantity = widget.ingredient.quantity.convertUnit(
              widget.ingredient.unit,
              targetUnit,
            );
            return ConversionResult(
              convertedQuantity: convertedQuantity,
              convertedUnit: targetUnit,
            );
          } catch (e) {
            return null;
          }
        })
        .whereType<ConversionResult>()
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.conversionResults)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.ingredient.name, style: Theme.of(context).textTheme.headlineSmall),
                    const Gap(4),
                    Text(
                      '${widget.ingredient.quantity.toDisplayString()} ${widget.ingredient.unit.symbol}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
            ),

            const Gap(24),

            Text(AppConstants.conversions, style: Theme.of(context).textTheme.titleLarge),

            const Gap(16),

            Expanded(
              child: _conversions.isEmpty
                  ? const Center(child: Text(AppConstants.noConversionsAvailable))
                  : ListView.builder(
                      itemCount: _conversions.length,
                      itemBuilder: (context, index) {
                        final conversion = _conversions[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8.0),
                          child: ListTile(
                            title: Text(
                              '${conversion.convertedQuantity.toDisplayString()} ${conversion.convertedUnit.symbol}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            subtitle: Text(conversion.convertedUnit.displayName),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
