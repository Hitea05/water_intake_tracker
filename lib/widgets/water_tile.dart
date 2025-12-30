import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_intake_tracker/models/water.dart';
import 'package:water_intake_tracker/provider/water_data.dart';

class WaterTile extends StatelessWidget {
  const WaterTile({super.key, required this.waterModel});

  final WaterModel waterModel;

  @override
  Widget build(BuildContext context) {
    var colorTheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Card(
        elevation: 4,
        shadowColor: colorTheme.inversePrimary,

        child: ListTile(
          title: Row(
            spacing: 20,
            children: [
              Icon(Icons.water_drop, size: 20, color: colorTheme.primary),
              Text(
                '${waterModel.amount.toStringAsFixed(2)} ${waterModel.unit}',
                style: textTheme.titleMedium,
              ),
            ],
          ),
          subtitle: Text(
            '${waterModel.dateTime.day} / ${waterModel.dateTime.month}',
          ),
          trailing: IconButton(
            onPressed: () async {
              bool? comfirmDelete = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete Confirmation'),
                  content: const Text(
                    'Are you sure you want to delete this entry?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('Cancle'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text('Yes'),
                    ),
                  ],
                ),
              );
              if (comfirmDelete == true && context.mounted) {
                Provider.of<WaterData>(
                  context,
                  listen: false,
                ).delete(waterModel);
              }
            },
            icon: Icon(Icons.delete),
          ),
        ),
      ),
    );
  }
}
