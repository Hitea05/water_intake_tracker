import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_intake_tracker/bars/bar_graph.dart';
import 'package:water_intake_tracker/provider/water_data.dart';
import 'package:water_intake_tracker/util/convert_datetime_tostring.dart';

class WaterSummary extends StatelessWidget {
  final DateTime startofWeek;
  const WaterSummary({super.key, required this.startofWeek});

  double calculateMaxAmount(
    WaterData waterData,
    String sunday,
    String monday,
    String tuesday,
    String wedsday,
    String thursday,
    String friday,
    String saturday,
  ) {
    double? maxAmount = 2500;
    List<double> values = [
      waterData.dailyWaterIntakeSummary()[sunday] ?? 0,
      waterData.dailyWaterIntakeSummary()[monday] ?? 0,
      waterData.dailyWaterIntakeSummary()[tuesday] ?? 0,
      waterData.dailyWaterIntakeSummary()[wedsday] ?? 0,
      waterData.dailyWaterIntakeSummary()[thursday] ?? 0,
      waterData.dailyWaterIntakeSummary()[friday] ?? 0,
      waterData.dailyWaterIntakeSummary()[saturday] ?? 0,
    ];

    values.sort();

    maxAmount = values.last * 1.2;

    return maxAmount == 0 ? 2500 : maxAmount;
  }

  @override
  Widget build(BuildContext context) {
    String sunday = convertDateTimeToString(startofWeek.add(Duration(days: 0)));
    String monday = convertDateTimeToString(startofWeek.add(Duration(days: 1)));
    String tuesday = convertDateTimeToString(
      startofWeek.add(Duration(days: 2)),
    );
    String wedsday = convertDateTimeToString(
      startofWeek.add(Duration(days: 3)),
    );
    String thursday = convertDateTimeToString(
      startofWeek.add(Duration(days: 4)),
    );
    String friday = convertDateTimeToString(startofWeek.add(Duration(days: 5)));
    String saturday = convertDateTimeToString(
      startofWeek.add(Duration(days: 6)),
    );
    return Consumer<WaterData>(
      builder: (context, value, child) => SizedBox(
        height: 200,
        child: BarGraph(
          sunWaterAmt: value.dailyWaterIntakeSummary()[sunday] ?? 0,
          monWaterAmt: value.dailyWaterIntakeSummary()[monday] ?? 0,
          tueWaterAmt: value.dailyWaterIntakeSummary()[tuesday] ?? 0,
          wedWaterAmt: value.dailyWaterIntakeSummary()[wedsday] ?? 0,
          thuWaterAmt: value.dailyWaterIntakeSummary()[thursday] ?? 0,
          friWaterAmt: value.dailyWaterIntakeSummary()[friday] ?? 0,
          satWaterAmt: value.dailyWaterIntakeSummary()[saturday] ?? 0,
          maxY: calculateMaxAmount(
            value,
            sunday,
            monday,
            tuesday,
            wedsday,
            thursday,
            friday,
            saturday,
          ),
        ),
      ),
    );
  }
}
