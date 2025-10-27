import 'package:auto_size_text/auto_size_text.dart';
import 'package:budgeta/main.dart';
import 'package:budgeta/widgets/formcard.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../controllers/controller.dart';
import 'package:budgeta/screens/screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pie_chart/pie_chart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SharedPreferences>(
      future: getSharedValues(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.connectionState == ConnectionState.done) {
          final obtainedData = snapshot.data;
          if (obtainedData == null ||
              !obtainedData.containsKey('viewOnBoarding')) {
            return BoardingScreen();
          } else {
            return DashBoardScreen(
              userName:
                  obtainedData.getString('userName') ?? 'Call Me WHEn ready',
            );
          }
        } else {
          return ErrorScreen();
        }
      },
    );
  }
}

class DashBoardScreen extends ConsumerWidget {
  final String userName;
  const DashBoardScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationControllerProvider);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: ListTile(
          subtitle: AutoSizeText(switch (DateTime.now().hour) {
            < 12 => 'Good Moring',
            > 12 && < 18 => 'Good AfterNoon',
            _ => 'Good Evening',
          }),
          title: AutoSizeText(userName),
        ),
        actions: [
          SizedBox(
            width: 100,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                      ),
                      context: context,
                      builder: (context) => FormCard(),
                    );
                  },
                  icon: const Icon(IconsaxPlusLinear.add),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(IconsaxPlusLinear.message_add),
                ),
              ],
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth * 0.02,
              vertical: constraints.maxHeight * 0.02,
            ),
            child: Column(
              children: [
                SizedBox(
                  height: constraints.maxHeight * 0.4,
                  child: Card(
                    elevation: 0,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                const AutoSizeText('Total Assets'),
                                const AutoSizeText('\$ 10,465'),
                              ],
                            ),
                            PopupMenuButton<String>(
                              position: PopupMenuPosition.under,
                              icon: const Icon(Icons.more_vert),
                              initialValue: 'Daily',
                              onSelected: (selected) {},
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'Daily',
                                  child: const Text('Daily'),
                                ),
                                PopupMenuItem(
                                  value: 'Monthly',
                                  child: const Text('Monthly'),
                                ),
                                PopupMenuItem(
                                  value: 'year',
                                  child: const Text('Year'),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Expanded(
                          child: SfCartesianChart(
                            plotAreaBorderWidth: 0,
                            backgroundColor: Colors.transparent,
                            plotAreaBackgroundColor: Colors.transparent,
                            series: <CartesianSeries<GraphValues, int>>[
                              LineSeries(
                                animationDuration: 200,
                                dataSource: dataSource,
                                dataLabelSettings: DataLabelSettings(
                                  isVisible: true,
                                ),
                                yValueMapper: (datum, int index) =>
                                    datum.amount,
                                xValueMapper: (datum, int index) => datum.year,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: constraints.maxHeight * 0.16,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          right: constraints.maxWidth * 0.02,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: constraints.maxHeight * 0.02,
                          horizontal: constraints.maxWidth * 0.02,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Colors.orange.withAlpha(50),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withAlpha(50),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(5),
                                    ),
                                  ),
                                  height: constraints.maxHeight * 0.05,
                                  width: constraints.maxWidth * 0.08,

                                  child: Icon(
                                    IconsaxPlusLinear.chart_2,
                                    color: Colors.orange,
                                  ),
                                ),
                                SizedBox(width: constraints.maxWidth * 0.1),
                                const AutoSizeText('Highest Expenses'),
                              ],
                            ),
                            AutoSizeText('\$500.'),
                            const AutoSizeText('last month you spent : \$ 354'),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: constraints.maxHeight * 0.02,
                          horizontal: constraints.maxWidth * 0.02,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.withAlpha(50),
                          borderRadius: BorderRadius.circular(5),
                        ),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: constraints.maxHeight * 0.05,
                                  width: constraints.maxWidth * 0.08,
                                  decoration: BoxDecoration(
                                    color: Colors.blueGrey.withAlpha(50),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(5),
                                    ),
                                  ),
                                  child: const Icon(
                                    IconsaxPlusLinear.chart_21,
                                    color: Colors.blueGrey,
                                  ),
                                ),
                                SizedBox(width: constraints.maxWidth * 0.1),
                                const AutoSizeText('Lowest Expenses'),
                              ],
                            ),
                            AutoSizeText('\$500.'),
                            const AutoSizeText('lowest purchase was : \$354'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // SECTION FOR PIE CHARTS
                SizedBox(
                  height: constraints.maxHeight * 0.4,
                  child: Card(
                    elevation: 0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ListTile(
                          title: const AutoSizeText('Income.'),
                          subtitle: const AutoSizeText('Total Funds Received.'),
                        ),
                        Row(
                          children: [
                            PieChart(
                              chartType: ChartType.ring,
                              chartRadius: constraints.maxHeight * 0.2,
                              colorList: [
                                Colors.purple,
                                Colors.grey,
                                Theme.of(context).primaryColor,
                              ],
                              dataMap: {
                                'Income': 20,
                                'Expense': 40,
                                'Give away': 40,
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        elevation: 0,
        onTap: (index) {
          ref
              .read(navigationControllerProvider.notifier)
              .navigateTo(index: index);
        },
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: Color(0xff2E9CA6),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.shifting,
        selectedIconTheme: const IconThemeData(color: Color(0xff2E9CA6)),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(IconsaxPlusLinear.home_2),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: const Icon(IconsaxPlusLinear.folder_cloud),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: const Icon(IconsaxPlusLinear.dollar_circle),
            label: 'Budget',
          ),
          BottomNavigationBarItem(
            icon: const Icon(IconsaxPlusLinear.wallet_add_1),
            label: 'Accounts',
          ),
        ],
      ),
    );
  }
}

class GraphValues {
  final int amount;
  final int year;
  GraphValues(this.amount, this.year);
}

final dataSource = <GraphValues>[
  GraphValues(10, 2015),
  GraphValues(80, 2016),
  GraphValues(70, 2017),
  GraphValues(10, 2018),
  GraphValues(10, 2019),
];

// enum for menu button
enum TimeFrame { daily, monthly, year }
