import 'dart:async';
import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class BarChartWidget extends StatefulWidget {
  BarChartWidget({super.key});

  final Color barBackgroundColor = Colors.white;
  final Color barColor = const Color(0xFF3296ff);
  final Color touchedBarColor = MainColors.blue100;

  @override
  State<StatefulWidget> createState() => BarChartWidgetState();
}

class BarChartWidgetState extends State<BarChartWidget> {
  final Duration animDuration = const Duration(milliseconds: 250);

  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height / 3.5,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: BarChart(
                mainBarData(),
                swapAnimationDuration: animDuration,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    bool isTouched = false,
    Color? barColor,
    double width = 35,
    List<int> showTooltips = const [],
  }) {
    barColor ??= widget.barColor;
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          borderRadius: BorderRadius.circular(3),
          toY: y,
          color: isTouched ? widget.touchedBarColor : barColor,
          width: width,
          borderSide: isTouched
              ? const BorderSide(color: MainColors.blue100)
              : const BorderSide(color: Colors.white, width: 0),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            // toY: 3,
            color: widget.barBackgroundColor,
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(7, (i) {
        switch (i) {
          case 0:
            return makeGroupData(0, .5, isTouched: i == touchedIndex);
          case 1:
            return makeGroupData(1, 1, isTouched: i == touchedIndex);
          case 2:
            return makeGroupData(2, 1, isTouched: i == touchedIndex);
          case 3:
            return makeGroupData(3, 1, isTouched: i == touchedIndex);
          case 4:
            return makeGroupData(4, 3, isTouched: i == touchedIndex);
          case 5:
            return makeGroupData(5, 2, isTouched: i == touchedIndex);
          case 6:
            return makeGroupData(6, .1, isTouched: i == touchedIndex);
          default:
            return throw Error();
        }
      }).reversed.toList();

  BarChartData mainBarData() {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (_) => Colors.blueGrey,
          tooltipHorizontalAlignment: FLHorizontalAlignment.right,
          tooltipMargin: -10,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {},
        ),
        touchCallback: (FlTouchEvent event, barTouchResponse) {
          setState(() {
            if (!event.isInterestedForInteractions ||
                barTouchResponse == null ||
                barTouchResponse.spot == null) {
              touchedIndex = -1;
              return;
            }
            touchedIndex = barTouchResponse.spot!.touchedBarGroupIndex;
          });
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: getTitles,
            reservedSize: 38,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 3,
            getTitlesWidget: (value, meta) {
              return Text(value.round().toString());
            },
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: const Border(
          left: BorderSide(
            color: MainColors.gray300,
          ),
        ),
      ),
      barGroups: showingGroups(),
      gridData: const FlGridData(show: false),
    );
  }

  Widget getTitles(double value, TitleMeta meta) {
    var style = MainFonts.mainFonts.copyWith(
      fontSize: 10,
      color: MainColors.gray600,
    );
    Widget text;
    var date = DateTime.now().subtract(Duration(days: value.toInt()));
    if (date.day == DateTime.now().day) {
      text = Text('Today', style: style);
    } else if (value == 6.0) {
      text = Text(
          DateFormat('dd\nMMM')
              .format(DateTime.now().subtract(Duration(days: value.toInt()))),
          textAlign: TextAlign.center,
          style: style);
    } else {
      text = Text(
          DateFormat('dd')
              .format(DateTime.now().subtract(Duration(days: value.toInt()))),
          style: style);
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      // space: 2,
      child: text,
    );
  }
}
