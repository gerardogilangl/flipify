import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/update_dummies/update_dummies.dart';
import 'package:secondhand_ecommerce/presentation/update/widgets/update_card.dart';

class UpdatePage extends StatefulWidget {
  const UpdatePage({super.key});

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: MainColors.gray50,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          title: Text(
            'Updates',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: TabBar(
              onTap: (val) {},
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
                  text: 'All',
                ),
                Tab(
                  text: 'From Seller',
                ),
                Tab(
                  text: 'From Buyer',
                ),
              ],
            ),
          ),
        ),
        body: ListView.builder(
            itemCount: UpdateDummies.updatesList().length,
            itemBuilder: (context, index) {
              var data = UpdateDummies.updatesList()[index];
              return UpdateCard(data: data);
            }),
      ),
    );
  }
}
