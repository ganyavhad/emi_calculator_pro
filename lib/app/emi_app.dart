import 'package:emi_calculator_pro/screens/emi_planner_home.dart';
import 'package:emi_calculator_pro/theme/app_palette.dart';
import 'package:flutter/material.dart';

class EmiCalculatorProApp extends StatelessWidget {
  const EmiCalculatorProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EMI Pro',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppPalette.blue,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppPalette.shell,
      ),
      home: const EmiPlannerHome(),
    );
  }
}
