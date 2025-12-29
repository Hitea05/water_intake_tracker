import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_intake_tracker/pages/home_page.dart';
import 'package:water_intake_tracker/provider/theme_provider.dart';
import 'package:water_intake_tracker/provider/water_data.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => WaterData(),
      child: MaterialApp(
        title: 'Water Intake Tracker',
        debugShowCheckedModeBanner: false,
        theme: themeProvider.currentTheme,
        home: HomePage(),
      ),
    );
  }
}
