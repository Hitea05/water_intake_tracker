import 'package:flutter/material.dart';
import 'package:water_intake_tracker/models/water.dart';

class WaterTile extends StatelessWidget {
  const WaterTile({super.key, required this.waterModel});

  final WaterModel waterModel;

  @override
  Widget build(BuildContext context) {
    var colorTheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Card(
      elevation: 4,

      child: ListTile(
        title: Row(
          children: [
            Icon(Icons.water_drop, size: 20, color: colorTheme.primary),
            Text(
              '${waterModel.amount.toStringAsFixed(2)} ${waterModel.unit}',
              style: textTheme.titleMedium,
            ),
          ],
        ),
        subtitle: Text(waterModel.id!),
      ),
    );
  }
}
