import 'package:flutter/material.dart';
import 'package:water_intake_tracker/widgets/theme_icon.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('About the App', style: textTheme.titleMedium),
        actions: [ThemeIcon()],
      ),
    );
  }
}
