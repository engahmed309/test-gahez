import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../provider_widgets/custom_static_container.dart';
import '../provider_widgets/latest_services_list.dart';
import '../user_widgets/custom_home_app_bar_widget.dart';
import '../user_widgets/row_title_text.dart';

class ProviderHomeScreen extends StatelessWidget {
  const ProviderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const CustomHomeAppBar(),

          // المنطقة المحتوية على الإحصائيات والمربعات
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Expanded(
                          child: CustomStaticContainer(
                            backGroundColor: kPrimaryColor,
                            count: "4",
                            title: "الطلبات المتاحة",
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: CustomStaticContainer(
                            count: "20",
                            backGroundColor: Color(0xFFDC2626),
                            title: "إجمالي الخدمات",
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'احصائيات',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    // الشهور سكرول + الشارت بارتفاع ثابت
                    const StatsChart(),
                    RowTitleText(titleTxt: "الخدمات الأخيرة", onTap: () {}),
                    LatestServicesList(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatsChart extends StatefulWidget {
  const StatsChart({super.key});

  @override
  State<StatsChart> createState() => _StatsChartState();
}

class _StatsChartState extends State<StatsChart> {
  final List<String> months = const [
    'يناير',
    'فبراير',
    'مارس',
    'إبريل',
    'مايو',
  ];
  int selected = 0;

  final List<_Point> blue = const [
    _Point('0', 8000),
    _Point('1', 18000),
    _Point('2', 13000),
    _Point('3', 22000),
    _Point('4', 17000),
    _Point('5', 19500),
    _Point('6', 12000),
    _Point('7', 15000),
    _Point('8', 21000),
  ];

  final List<_Point> red = const [
    _Point('0', 5000),
    _Point('1', 8000),
    _Point('2', 16000),
    _Point('3', 14000),
    _Point('4', 21000),
    _Point('5', 11000),
    _Point('6', 9000),
    _Point('7', 15000),
    _Point('8', 22000),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // الشهور + السنة — سكرول أفقي
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(top: 4, bottom: 8),
          child: Row(
            children: List.generate(months.length, (i) {
              final sel = i == selected;
              return Padding(
                padding: EdgeInsets.only(left: i == months.length - 1 ? 0 : 12),
                child: Column(
                  children: [
                    const Text(
                      '2024',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => setState(() => selected = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: sel
                              ? const Color(0xFF3B82F6)
                              : const Color(0xFFE5E7EB),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          months[i],
                          style: TextStyle(
                            color: sel ? Colors.white : Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),

        // الشارت: عرض كامل + ارتفاع ثابت 200
        SizedBox(
          width: double.infinity,
          height: 200,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000), // ظل خفيف
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,
              margin: const EdgeInsets.fromLTRB(12, 8, 12, 16),
              primaryXAxis: const CategoryAxis(isVisible: false),
              primaryYAxis: NumericAxis(
                minimum: 0,
                maximum: 25000,
                interval: 5000,
                axisLine: const AxisLine(width: 0),
                majorGridLines: const MajorGridLines(
                  width: 1,
                  color: Color(0xFFE5E7EB),
                ),
                labelStyle: const TextStyle(color: Colors.black54),
                axisLabelFormatter: (args) {
                  final v = args.value.toInt();
                  return ChartAxisLabel(
                    '${(v / 1000).toStringAsFixed(v % 10000 == 0 ? 0 : 1)}k',
                    const TextStyle(color: Colors.black54, fontSize: 12),
                  );
                },
              ),
              series: <CartesianSeries>[
                // تعبئة وردية تحت الأزرق
                SplineAreaSeries<_Point, String>(
                  dataSource: blue,
                  xValueMapper: (p, _) => p.x,
                  yValueMapper: (p, _) => p.y,
                  splineType: SplineType.natural,
                  color: const Color(0xFFFFE4E6),
                  borderWidth: 0,
                ),

                // الخط الأزرق
                SplineSeries<_Point, String>(
                  dataSource: blue,
                  xValueMapper: (p, _) => p.x,
                  yValueMapper: (p, _) => p.y,
                  splineType: SplineType.natural,
                  color: const Color(0xFF3B82F6),
                  width: 3,
                  markerSettings: const MarkerSettings(isVisible: false),
                ),

                // الخط الأحمر المتقطع
                SplineSeries<_Point, String>(
                  dataSource: red,
                  xValueMapper: (p, _) => p.x,
                  yValueMapper: (p, _) => p.y,
                  splineType: SplineType.natural,
                  color: const Color(0xFFEF4444),
                  width: 2.5,
                  dashArray: const <double>[6, 4],
                  markerSettings: const MarkerSettings(isVisible: false),
                ),

                // نقطة حمراء عند بداية الأحمر
                ScatterSeries<_Point, String>(
                  dataSource: [red.first],
                  xValueMapper: (p, _) => p.x,
                  yValueMapper: (p, _) => p.y,
                  color: const Color(0xFFEF4444),
                  markerSettings: const MarkerSettings(
                    isVisible: true,
                    width: 12,
                    height: 12,
                    shape: DataMarkerType.circle,
                  ),
                ),
              ],

              // سهم أحمر عند نهاية الأحمر
              annotations: <CartesianChartAnnotation>[
                CartesianChartAnnotation(
                  coordinateUnit: CoordinateUnit.point,
                  x: red.last.x,
                  y: red.last.y,
                  widget: const Icon(
                    Icons.play_arrow,
                    size: 22,
                    color: Color(0xFFEF4444),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Point {
  final String x;
  final double y;
  const _Point(this.x, this.y);
}
