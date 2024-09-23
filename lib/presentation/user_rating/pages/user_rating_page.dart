import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class UserRatingPage extends StatefulWidget {
  const UserRatingPage({super.key});

  @override
  State<UserRatingPage> createState() => _UserRatingPageState();
}

class _UserRatingPageState extends State<UserRatingPage> {
  List<String> filterList = [
    'Newest',
    'Highest',
    'Lowest',
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: MainColors.gray100,
        appBar: AppBar(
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
            'User Rating',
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
                  text: 'From Buyers',
                ),
                Tab(
                  text: 'From Sellers',
                ),
              ],
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 12.5),
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '5.0',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            child: Row(
                              children: List.generate(5, (val) {
                                return SvgPicture.asset(
                                  'assets/icons/star_filled.svg',
                                  width: 16,
                                );
                              }),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            child: Text(
                              '5 Reviews',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                color: MainColors.gray700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        width: 1,
                        color: MainColors.gray60,
                      ),
                      Column(
                        children: List.generate(5, (val) {
                          var values = (val - 5);
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                Text(
                                  values.toString().replaceAll("-", ""),
                                  style: MainFonts.mainFonts.copyWith(
                                    fontSize: 14,
                                    color: MainColors.gray700,
                                  ),
                                ),
                                Stack(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      width: MediaQuery.of(context).size.width /
                                          1.65,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(9),
                                        color: MainColors.gray200,
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(left: 8),
                                      width:
                                          MediaQuery.of(context).size.width / 4,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(9),
                                        color: MainColors.yellow300,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Row(
                    children: filterList.map((e) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: MainColors.gray800,
                      ),
                    ),
                    child: Text(
                      e,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: MainColors.gray800,
                      ),
                    ),
                  );
                }).toList()),
              ),
              Column(
                children: List.generate(5, (val) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    color: Colors.white,
                    child: Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(right: 8),
                          height: 60,
                          width: 60,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/shop/nb.jpg',
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: List.generate(5, (val) {
                                      return SvgPicture.asset(
                                        'assets/icons/star_filled.svg',
                                        width: 12,
                                      );
                                    }),
                                  ),
                                  Text(
                                    '3d ago',
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 12,
                                      color: MainColors.gray700,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                margin: const EdgeInsets.symmetric(vertical: 7),
                                child: Text(
                                  'Jimmy said',
                                  style: MainFonts.mainFonts.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: MainColors.gray900,
                                  ),
                                ),
                              ),
                              Text(
                                'Good products and fast delivery',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  color: MainColors.gray900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
