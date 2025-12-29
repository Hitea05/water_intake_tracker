import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:water_intake_tracker/models/water.dart';

class WaterData extends ChangeNotifier {
  List<WaterModel> waterDataList = [];

  void addWater(WaterModel water) async {
    final url = Uri.https(
      'water-intake-eaeba-default-rtdb.firebaseio.com',
      'water.json',
    );

    var response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "amount": double.parse(water.amount.toString()),
        "dateTime": DateTime.now().toIso8601String(),
        "unit": "ml",
      }),
    );
    if (response.statusCode == 200) {
      final extractedData = json.decode(response.body) as Map<String, dynamic>;

      waterDataList.add(
        WaterModel(
          id: extractedData['name'],
          amount: water.amount,
          dateTime: DateTime.parse(water.dateTime.toString()),
          unit: water.unit,
        ),
      );
    }
    notifyListeners();
  }

  Future<List<WaterModel>> getWater() async {
    final url = Uri.https(
      'water-intake-eaeba-default-rtdb.firebaseio.com',
      'water.json',
    );
    final response = await http.get(url);
    if (response.statusCode == 200 && response.body != 'null') {
      waterDataList.clear();
      final extractedData = json.decode(response.body) as Map<String, dynamic>;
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
}
