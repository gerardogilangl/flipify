import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';

class NewOrderHeader extends StatelessWidget implements PreferredSizeWidget {
  final Function(int val) onTap;
  const NewOrderHeader({
    super.key,
    required this.onTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(140);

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
        'New Order',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Column(
          children: [
            const MainSearchFormField(),
            const SizedBox(
              height: 5,
            ),
            TabBar(
              isScrollable: true,
              onTap: onTap,
              indicatorSize: TabBarIndicatorSize.tab,
              tabAlignment: TabAlignment.start,
              indicatorColor: MainColors.green500,
              dividerColor: MainColors.gray300,
              labelPadding: const EdgeInsets.symmetric(horizontal: 30),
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
                  text: 'All',
                ),
                Tab(
                  text: 'Paid',
                ),
                Tab(
                  text: 'Confirmed',
                ),
                Tab(
                  text: 'Completed',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
