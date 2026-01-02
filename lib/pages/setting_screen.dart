import 'package:flutter/material.dart';
import 'package:water_intake_tracker/widgets/theme_icon.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Setting', style: textTheme.titleMedium),
        actions: [ThemeIcon()],
      ),
    );
  }
}
