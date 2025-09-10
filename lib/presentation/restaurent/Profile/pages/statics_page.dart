import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/history/transaction_detail.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class StatsPage extends StatefulWidget {
  @override
  _StatsPageState createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> with TickerProviderStateMixin {
  late TabController _tabController;
  bool isThisWeekSelected = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Statistics",
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button and title

            // Tab Bar
            Container(
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isThisWeekSelected = true;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isThisWeekSelected
                                  ? AppColors.tealvhelp
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'This Week',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isThisWeekSelected
                                ? AppColors.tealvhelp
                                : Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isThisWeekSelected = false;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: !isThisWeekSelected
                                  ? AppColors.tealvhelp
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'This Month',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: !isThisWeekSelected
                                ? AppColors.tealvhelp
                                : Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: isThisWeekSelected
                  ? _buildThisWeekContent()
                  : _buildThisMonthContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThisWeekContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Today Section with Pie Chart
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Today',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    // Pie Chart
                    Expanded(
                      flex: 2,
                      child: Container(
                        height: 120,
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 30,
                            sections: [
                              PieChartSectionData(
                                value: 60,
                                color: Colors.blue,
                                radius: 40,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                value: 30,
                                color: Colors.green,
                                radius: 40,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                value: 10,
                                color: Colors.red,
                                radius: 40,
                                showTitle: false,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    // Legend
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLegendItem(Colors.blue, 'Ordered (50)'),
                          SizedBox(height: 8),
                          _buildLegendItem(Colors.green, 'Delivered (40)'),
                          SizedBox(height: 8),
                          _buildLegendItem(Colors.red, 'Cancelled (10)'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          // This Week Bar Chart
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'This Week',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      maxY: 200,
                      barGroups: _getWeeklyBarData(),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              const days = [
                                'SUN',
                                'MON',
                                'TUE',
                                'WED',
                                'THU',
                                'FRI',
                                'SAT'
                              ];
                              return Text(
                                days[value.toInt()],
                                style: TextStyle(fontSize: 12),
                              );
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: FlGridData(show: false),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildLegendItem(Colors.blue, 'Orders (500)'),
                    _buildLegendItem(Colors.green, 'Delivered (400)'),
                    _buildLegendItem(Colors.red, 'Cancelled (50)'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThisMonthContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Order Status Chart
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order\'s Status',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      'January\n2024',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      maxY: 1000,
                      barGroups: _getMonthlyBarData(),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              const weeks = [
                                'Week 1',
                                'Week 2',
                                'Week 3',
                                'Week 4'
                              ];
                              return Text(
                                weeks[value.toInt()],
                                style: TextStyle(fontSize: 12),
                              );
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: FlGridData(show: false),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildLegendItem(Colors.blue, 'Orders (500)'),
                    _buildLegendItem(Colors.green, 'Delivered (450)'),
                    _buildLegendItem(Colors.red, 'Cancelled (50)'),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          // Weekly Details
          ..._buildWeeklyDetails(),
        ],
      ),
    );
  }

  List<Widget> _buildWeeklyDetails() {
    final List<TransactionWeek> weeklyData = [
      TransactionWeek(
        year: 2024,
        week: 1,
        dateFrom: DateTime(2024, 1, 1),
        dateTo: DateTime(2024, 1, 7),
        totalOrders: "50",
        completedOrders: "45",
        totalRevenue: "5000",
        vendorTotalAmount: "2500",
        settledOrders: "1", // 1 = Paid, 0 = Not Paid
      ),
      TransactionWeek(
        year: 2024,
        week: 2,
        dateFrom: DateTime(2024, 1, 8),
        dateTo: DateTime(2024, 1, 14),
        totalOrders: "40",
        completedOrders: "35",
        totalRevenue: "3600",
        vendorTotalAmount: "1800",
        settledOrders: "0",
      ),
      TransactionWeek(
        year: 2024,
        week: 3,
        dateFrom: DateTime(2024, 1, 15),
        dateTo: DateTime(2024, 1, 21),
        totalOrders: "60",
        completedOrders: "55",
        totalRevenue: "6400",
        vendorTotalAmount: "3200",
        settledOrders: "1",
      ),
      TransactionWeek(
        year: 2024,
        week: 4,
        dateFrom: DateTime(2024, 1, 22),
        dateTo: DateTime(2024, 1, 28),
        totalOrders: "35",
        completedOrders: "30",
        totalRevenue: "4200",
        vendorTotalAmount: "2100",
        settledOrders: "0",
      ),
    ];
    return List.generate(weeklyData.length, (index) {
      final transaction = weeklyData[index];
      return EntryAnimation(
        screenKey: "transaction",
        delay: Duration(milliseconds: index * 100),
        child: CardContainer(
          margin: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
          radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
          color: AppColors.tealvhelp,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.PADDING_SIZE_DEFAULT,
              vertical: Dimensions.PADDING_SIZE_OVER_LARGE,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
            ),
            margin: EdgeInsets.only(
              left: Dimensions.PADDING_SIZE_DEFAULT,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Week ${transaction.week.toString().padLeft(2, '0')}",
                      style: poppinsBold.copyWith(
                        color: Theme.of(context).shadowColor,
                        fontSize: Dimensions.fontSizeLarge,
                      ),
                    ),
                    SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                    Text(
                      "${DateFormat('MMM dd').format(transaction.dateFrom!)} - ${DateFormat('MMM dd').format(transaction.dateTo!)}",
                      style: poppinsRegular.copyWith(
                        color: Theme.of(context).shadowColor,
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                    ),
                  ],
                ),
                Text(
                  "AED ${transaction.vendorTotalAmount}",
                  style: poppinsBold.copyWith(
                    color: Theme.of(context).shadowColor,
                    fontSize: Dimensions.fontSizeOverLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(fontSize: 12, color: Colors.black87),
        ),
      ],
    );
  }

  List<BarChartGroupData> _getWeeklyBarData() {
    return [
      _createBarGroup(0, [80, 60, 20]),
      _createBarGroup(1, [70, 50, 15]),
      _createBarGroup(2, [60, 45, 10]),
      _createBarGroup(3, [90, 70, 18]),
      _createBarGroup(4, [75, 55, 12]),
      _createBarGroup(5, [85, 65, 16]),
      _createBarGroup(6, [80, 60, 14]),
    ];
  }

  List<BarChartGroupData> _getMonthlyBarData() {
    return [
      _createBarGroup(0, [400, 350, 50]),
      _createBarGroup(1, [500, 450, 50]),
      _createBarGroup(2, [300, 250, 50]),
      _createBarGroup(3, [450, 400, 50]),
    ];
  }

  BarChartGroupData _createBarGroup(int x, List<double> values) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: values[0] + values[1] + values[2],
          color: Colors.blue,
          width: 20,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
          rodStackItems: [
            BarChartRodStackItem(0, values[0], Colors.blue),
            BarChartRodStackItem(
                values[0], values[0] + values[1], Colors.green),
            BarChartRodStackItem(values[0] + values[1],
                values[0] + values[1] + values[2], Colors.red),
          ],
        ),
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

void main() {
  runApp(MaterialApp(home: StatsPage()));
}
