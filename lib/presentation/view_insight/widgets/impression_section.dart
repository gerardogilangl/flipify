import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/widgets/bar_cart/bar_chart.dart';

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
          Text(
            'Impressions',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          BarChartSample1(),
        ],
      ),
    );
  }
}
