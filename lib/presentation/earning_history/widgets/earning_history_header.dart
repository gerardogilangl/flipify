import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class EarningHistoryHeader extends StatelessWidget
    implements PreferredSizeWidget {
  final Function(int val) onTabChanged;
  const EarningHistoryHeader({
    super.key,
    required this.onTabChanged,
  });

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      leading: InkWell(
        onTap: () {
          context.pop();
        },
        child: const Icon(
          Icons.arrow_back_ios,
          size: 16,
          color: Colors.black,
        ),
      ),
      title: Text(
        'Earning History',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
      bottom: PreferredSize(
          preferredSize: Size.fromHeight(100),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Text(
                      '22 Apr 2022 - 4 Feb 2023',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              TabBar(
                onTap: onTabChanged,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorColor: MainColors.green500,
                dividerColor: MainColors.gray300,
                unselectedLabelStyle: MainFonts.mainFonts.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                labelStyle: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black),
                tabs: const [
                  Tab(
                    text: 'Income',
                  ),
                  Tab(
                    text: 'Withdrawals',
                  ),
                ],
              ),
            ],
          )),
    );
  }
}
