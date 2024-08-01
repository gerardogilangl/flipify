import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ProfileTabbarWidget extends StatelessWidget {
  final Function(int val) onTabChanged;
  const ProfileTabbarWidget({
    super.key,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TabBar(
        onTap: onTabChanged,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorColor: MainColors.green500,
        dividerColor: MainColors.gray300,
        unselectedLabelStyle: MainFonts.mainFonts.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: MainFonts.mainFonts.copyWith(
            fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
        tabs: const [
          Tab(
            text: 'Listing',
          ),
          Tab(
            text: 'Transaction',
          ),
        ]);
  }
}
