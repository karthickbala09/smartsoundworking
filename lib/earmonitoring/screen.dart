import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:fl_chart/fl_chart.dart';

class EarScreen extends StatefulWidget {
  const EarScreen({super.key});

  @override
  State<EarScreen> createState() => _EarScreenState();
}

class _EarScreenState extends State<EarScreen> {
  String formattedDate = '';
  String year = '';
  double percent = 0.0;

  final List<String> months = [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun",
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
  ];

  final List<List<double>> monthlyDuration = [
    [30, 50, 40, 60, 80, 55, 70],
    [45, 60, 35, 55, 65, 70, 50],
    [25, 45, 50, 70, 75, 65, 55],
    [60, 40, 50, 80, 90, 60, 70],
    [50, 55, 65, 70, 85, 75, 80],
    [40, 45, 55, 60, 65, 70, 50],
    [70, 75, 65, 55, 80, 90, 85],
    [60, 65, 75, 85, 90, 70, 60],
    [55, 50, 65, 70, 80, 85, 75],
    [60, 65, 70, 75, 80, 85, 90],
    [45, 55, 65, 70, 60, 75, 80],
    [70, 75, 80, 85, 90, 95, 100],
  ];

  final List<List<double>> monthlySound = [
    [70, 75, 60, 85, 90, 65, 80],
    [65, 70, 80, 75, 85, 90, 70],
    [60, 65, 70, 80, 90, 75, 85],
    [75, 80, 85, 70, 65, 90, 95],
    [85, 90, 95, 80, 75, 70, 65],
    [60, 70, 65, 75, 85, 90, 80],
    [95, 90, 85, 80, 75, 70, 65],
    [80, 75, 70, 65, 90, 85, 95],
    [85, 80, 75, 90, 95, 70, 65],
    [70, 75, 80, 85, 90, 95, 100],
    [65, 70, 75, 80, 85, 90, 95],
    [100, 95, 90, 85, 80, 75, 70],
  ];

  double animationFactor = 0.0; // 🔹 controls bar animation

  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    formattedDate = DateFormat('dd MMMM').format(now);
    year = DateFormat('yyyy').format(now);

    // Animate circle after small delay
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        percent = 0.6;
      });
    });

    // Animate bars initially
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        animationFactor = 1.0;
      });
    });
  }

  void animateBars() {
    setState(() {
      animationFactor = 0.0;
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        animationFactor = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 80.h,
        elevation: 5,
        backgroundColor: Colors.teal.shade200,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 14.w, bottom: 5.h, top: 15.h),
              child: Text(
                "$formattedDate $year",
                style: TextStyle(fontSize: 12.sp),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 14.w),
              child: Text(
                "Today",
                style: TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          children: [
            // 🔹 Today Circle Section
            Material(
              elevation: 5,
              borderRadius: BorderRadius.circular(15.r),
              child: Container(
                height: 200.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularPercentIndicator(
                          animation: true,
                          animationDuration: 800,
                          radius: 100.r,
                          lineWidth: 18.w,
                          percent: percent,
                          progressColor: Colors.red,
                          backgroundColor: Colors.red.shade200,
                          circularStrokeCap: CircularStrokeCap.round,
                        ),
                        CircularPercentIndicator(
                          animation: true,
                          animationDuration: 800,
                          radius: 70.r,
                          lineWidth: 15.w,
                          percent: percent,
                          progressColor: Colors.orange,
                          backgroundColor: Colors.orange.shade200,
                          circularStrokeCap: CircularStrokeCap.round,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("${(percent * 100).round()}%",
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red)),
                            Text("${(percent * 100).round()}%",
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange)),
                          ],
                        )
                      ],
                    ),
                    SizedBox(width: 20.w),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(width: 12.w, height: 12.w, color: Colors.red),
                            SizedBox(width: 6.w),
                            Text("Duration"),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          children: [
                            Container(width: 12.w, height: 12.w, color: Colors.orange),
                            SizedBox(width: 6.w),
                            Text("Sound Level"),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),

            SizedBox(height: 30.h),

            // 🔹 Monthly History Section
            Text(
              "Monthly History",
              style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal),
            ),
            SizedBox(height: 20.h),

            // 🔹 PageView for each month
            Expanded(
              child: PageView.builder(
                itemCount: months.length,
                controller: PageController(viewportFraction: 1),
                onPageChanged: (index) => animateBars(), // 🔹 re-animate bars
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Text(
                        months[index],
                        style: TextStyle(
                            fontSize: 22.sp, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 15.h),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: BarChart(
                            BarChartData(
                              barGroups: List.generate(7, (day) {
                                return BarChartGroupData(
                                  x: day,
                                  barRods: [
                                    BarChartRodData(
                                      toY: monthlyDuration[index][day] *
                                          animationFactor, // 🔹 animate
                                      color: Colors.red,
                                      width: 12.w,
                                      borderRadius: BorderRadius.circular(4.r),
                                    ),
                                    BarChartRodData(
                                      toY: (monthlySound[index][day] / 2) *
                                          animationFactor, // 🔹 animate
                                      color: Colors.orange,
                                      width: 12.w,
                                      borderRadius: BorderRadius.circular(4.r),
                                    ),
                                  ],
                                );
                              }),
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      return Text("D${value.toInt() + 1}",
                                          style: TextStyle(fontSize: 10.sp));
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                    sideTitles: SideTitles(showTitles: false)),
                                rightTitles: AxisTitles(
                                    sideTitles: SideTitles(showTitles: false)),
                                topTitles: AxisTitles(
                                    sideTitles: SideTitles(showTitles: false)),
                              ),
                              borderData: FlBorderData(show: false),
                              gridData: FlGridData(show: false),
                              // --- Replace your existing barTouchData: BarTouchData(...) with this ---
                              barTouchData: BarTouchData(
                                enabled: true,
                                touchTooltipData: BarTouchTooltipData(
                                  // keep tooltip padding and let the library pick the bg color
                                  tooltipPadding: const EdgeInsets.all(8),
                                  // use getTooltipItem to format text shown inside tooltip
                                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                                    final label = rodIndex == 0 ? "Duration" : "Sound Level";
                                    final unit = rodIndex == 0 ? " hrs" : "%";
                                    return BarTooltipItem(
                                      "$label: ${rod.toY.toStringAsFixed(1)}$unit",
                                      const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                    );
                                  },
                                ),
                              ),

                            ),
                            swapAnimationDuration:
                            const Duration(milliseconds: 800),
                            swapAnimationCurve: Curves.easeInOut,
                          ),
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
