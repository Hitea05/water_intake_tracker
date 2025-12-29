import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_intake_tracker/models/water.dart';
import 'package:water_intake_tracker/provider/water_data.dart';
import 'package:water_intake_tracker/widgets/theme_icon.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final amountController = TextEditingController();

  @override
  void initState() {
    Provider.of<WaterData>(context, listen: false).getWater();
    super.initState();
  }

  void saveWater() async {
    Provider.of<WaterData>(context, listen: false).addWater(
      WaterModel(
        amount: double.parse(amountController.text),
        dateTime: DateTime.now(),
        unit: 'ml',
      ),
    );
    if (!context.mounted) {
      return;
    }
  }

  // void saveWater(String amount) async {
  //   final url = Uri.https(
  //     'water-intake-eaeba-default-rtdb.firebaseio.com',
  //     'water.json',
  //   );

  //   var response = await http.post(
  //     url,
  //     headers: {"Content-Type": "application/json"},
  //     body: json.encode({
  //       "amount": double.parse(amount),
  //       "dateTime": DateTime.now().toIso8601String(),
  //       "unit": "ml",
  //     }),
  //   );
  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     print('Data saved');
  //   } else {
  //     print('Failed to save data');
  //   }
  // }

  void addWater() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Center(child: Text('Add Water')),

        content: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          spacing: 30,
          children: [
            Text('Add water to your daily intake.'),
            TextField(
              controller: amountController,
              decoration: InputDecoration(
                labelText: 'Enter amount',
                prefixIcon: Icon(Icons.water_drop_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              keyboardType: TextInputType.numberWithOptions(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              amountController.clear();
              Navigator.pop(context);
            },
            child: Text('Cancle'),
          ),
          TextButton(
            onPressed: () {
              saveWater();
              amountController.clear();
              Navigator.pop(context);
              // saveWater(amountController.text);
              // amountController.clear();
              // Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var colortheme = Theme.of(context).colorScheme;
    var textTheme = Theme.of(context).textTheme;
    return Consumer<WaterData>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          title: Text('Weekly :', style: textTheme.titleLarge),
          centerTitle: true,
          backgroundColor: colortheme.inversePrimary,
          actions: [ThemeIcon()],
        ),
        body: ListView.builder(
          itemCount: value.waterDataList.length,
          itemBuilder: (context, index) {
            final waterModel = value.waterDataList[index];
            return ListTile(
              title: Text(waterModel.amount.toString()),
              subtitle: Text(waterModel.id.toString()),
            );
          },
        ),
        drawer: SafeArea(child: Drawer()),
        floatingActionButton: Row(
          mainAxisAlignment: .center,
          children: [
            FloatingActionButton(
              elevation: 20,

              onPressed: addWater,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20),
              ),
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
