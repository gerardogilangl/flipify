import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/widgets/bar_cart/bar_chart_widget.dart';

class ImpressionSection extends StatefulWidget {
  const ImpressionSection({super.key});

  @override
  State<ImpressionSection> createState() => _ImpressionSectionState();
}

class _ImpressionSectionState extends State<ImpressionSection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Impressions',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          BarChartWidget(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 8),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: const Color(0xFF3296ff),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Impressions',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      color: MainColors.gray500,
                    ),
                  ),
                  Text(
                    'No. of times people see your listing',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 12,
                      color: MainColors.gray500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
