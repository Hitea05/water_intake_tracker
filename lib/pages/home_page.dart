import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:water_intake_tracker/models/water.dart';
import 'package:water_intake_tracker/pages/about.dart';
import 'package:water_intake_tracker/pages/setting_screen.dart';
import 'package:water_intake_tracker/provider/water_data.dart';
import 'package:water_intake_tracker/widgets/theme_icon.dart';
import 'package:water_intake_tracker/widgets/water_summary.dart';
import 'package:water_intake_tracker/widgets/water_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final amountController = TextEditingController();

  bool _isLoading = true;

  @override
  void initState() {
    loadData();
    super.initState();
  }

  void loadData() async {
    try {
      await Provider.of<WaterData>(context, listen: false).getWater();
    } catch (e) {
      print("Error loading: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              saveWater();
              amountController.clear();
              Navigator.pop(context);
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
          title: Text(
            'Weekly : ${value.calculateWeeklyWaterIntake()} ml',
            style: textTheme.titleLarge,
          ),
          centerTitle: true,
          backgroundColor: colortheme.inversePrimary,
          actions: [ThemeIcon()],
        ),
        body: ListView(
          children: [
            WaterSummary(startofWeek: value.getStartOfWeek()),
            !_isLoading
                ? value.waterDataList.isEmpty
                      ? Center(
                          child: Text(
                            'There is no data.',
                            style: textTheme.bodyMedium,
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: value.waterDataList.length,
                          itemBuilder: (context, index) {
                            final waterModel = value.waterDataList[index];
                            return WaterTile(waterModel: waterModel);
                          },
                        )
                : const Center(child: CircularProgressIndicator()),
          ],
        ),
        drawer: SafeArea(
          child: Drawer(
            child: ListView(
              children: [
                Column(
                  spacing: 20,
                  mainAxisAlignment: .start,
                  crossAxisAlignment: .start,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(
                        color: colortheme.inversePrimary,
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        'Water Intake Go',
                        style: textTheme.displaySmall!.copyWith(
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SettingScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Setting',
                        style: textTheme.displaySmall!.copyWith(fontSize: 16),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AboutScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'About',
                        style: textTheme.displaySmall!.copyWith(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: .centerFloat,
        floatingActionButton: FloatingActionButton(
          elevation: 20,
          isExtended: true,
          onPressed: addWater,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
