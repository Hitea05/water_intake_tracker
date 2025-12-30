import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_intake_tracker/bars/bar_graph.dart';
import 'package:water_intake_tracker/provider/water_data.dart';

class WaterSummary extends StatelessWidget {
  final DateTime startofWeek;
  const WaterSummary({super.key, required this.startofWeek});

  @override
  Widget build(BuildContext context) {
    return Consumer<WaterData>(
      builder: (context, value, child) => SizedBox(
        height: 200,
        child: BarGraph(
          sunWaterAmt: 60,
          monWaterAmt: 10,
          tueWaterAmt: 20,
          wedWaterAmt: 30,
          thuWaterAmt: 30,
          friWaterAmt: 10,
          satWaterAmt: 20,
          maxY: 100,
        ),
      ),
    );
  }
}
