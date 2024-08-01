import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_information_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_listing_tab.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_new_order_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_tabbar_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_top_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_transaction_tab.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProfileTopWidget(),
            const ProfileInformationWidget(),
            const ProfileNewOrderWidget(),
            ProfileTabbarWidget(
              onTabChanged: (val) {
                setState(() {
                  currentIndex = val;
                });
              },
            ),
            IndexedStack(
              index: currentIndex,
              children: [
                ProfileListingTab(),
                ProfileTransactionTab(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
