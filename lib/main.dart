import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/constants/app_route.dart';
import 'data/models/ingredient.dart';
import 'presentation/screens/input_screen.dart';
import 'presentation/screens/result_screen.dart';

void main() {
  runApp(const UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: AppRoute.inputRoute,
      routes: {AppRoute.inputRoute: (context) => const InputScreen()},
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoute.resultRoute:
            final ingredient = settings.arguments as Ingredient;
            return MaterialPageRoute(builder: (context) => ResultScreen(ingredient: ingredient));
          default:
            return MaterialPageRoute(builder: (context) => const InputScreen());
        }
      },
    );
  }
}
