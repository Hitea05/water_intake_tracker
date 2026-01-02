import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:water_intake_tracker/models/water.dart';
import 'package:water_intake_tracker/util/convert_datetime_tostring.dart';

class WaterData extends ChangeNotifier {
  List<WaterModel> waterDataList = [];

  Future<void> addWater(WaterModel water) async {
    final url = Uri.https(
      'water-intake-eaeba-default-rtdb.firebaseio.com',
      'water.json',
    );
    try {
      var response = await http
          .post(
            url,
            headers: {"Content-Type": "application/json"},
            body: json.encode({
              "amount": water.amount,
              "dateTime": DateTime.now().toIso8601String(),
              "unit": "ml",
            }),
          )
          .timeout(Duration(seconds: 10));
      if (response.statusCode == 200) {
        final extractedData =
            json.decode(response.body) as Map<String, dynamic>;

        waterDataList.add(
          WaterModel(
            id: extractedData['name'],
            amount: water.amount,
            dateTime: water.dateTime,
            unit: water.unit,
          ),
        );
      }
      notifyListeners();
    } on SocketException {
      print('Network blocked. Data not save to cloud.');
    } catch (e) {
      print('Error saving data: $e');
    }
  }

  Future<List<WaterModel>> getWater() async {
    final url = Uri.https(
      'water-intake-eaeba-default-rtdb.firebaseio.com',
      'water.json',
    );
    waterDataList.clear();
    try {
      final response = await http.get(url).timeout(Duration(seconds: 10));
      if (response.statusCode == 200 && response.body != 'null') {
        final extractedData =
            json.decode(response.body) as Map<String, dynamic>;
        for (var water in extractedData.entries) {
          waterDataList.add(
            WaterModel(
              id: water.key,
              amount: water.value['amount'],
              dateTime: DateTime.parse(water.value['dateTime']),
              unit: water.value['unit'],
            ),
          );
        }
      }
      notifyListeners();
      return waterDataList;
    } catch (e) {
      print("Error fetching data: $e");
      return [];
    }
  }

  String getWeekday(DateTime dateTime) {
    switch (dateTime.weekday) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }

  DateTime getStartOfWeek() {
    DateTime? startofWeek;
    DateTime now = DateTime.now();
    int currentWeekday = now.weekday;
    startofWeek = now.subtract(Duration(days: currentWeekday - 1));
    return startofWeek;
  }

  void delete(WaterModel waterModel) {
    final url = Uri.https(
      'water-intake-eaeba-default-rtdb.firebaseio.com',
      'water/${waterModel.id}.json',
    );
    http.delete(url);

    waterDataList.removeWhere((element) => element.id == waterModel.id!);
    notifyListeners();
  }

  String calculateWeeklyWaterIntake() {
    double weeklyWaterIntake = 0;

    for (var water in waterDataList) {
      weeklyWaterIntake += water.amount;
    }

    return weeklyWaterIntake.toStringAsFixed(2);
  }

  Map<String, double> dailyWaterIntakeSummary() {
    Map<String, double> dailyIntakeSummary = {};

    for (var water in waterDataList) {
      String date = convertDateTimeToString(water.dateTime);
      double amount = water.amount;

      if (dailyIntakeSummary.containsKey(date)) {
        double currentAmount = dailyIntakeSummary[date]!;
        currentAmount += amount;
        dailyIntakeSummary[date] = currentAmount;
      } else {
        dailyIntakeSummary.addAll({date: amount});
      }
    }
    return dailyIntakeSummary;
  }
}
