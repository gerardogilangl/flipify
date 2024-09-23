import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/view_insight/widgets/clicks_section.dart';
import 'package:secondhand_ecommerce/presentation/view_insight/widgets/impression_section.dart';
import 'package:secondhand_ecommerce/presentation/view_insight/widgets/insight_offer_section.dart';
import 'package:secondhand_ecommerce/presentation/view_insight/widgets/insight_product_section.dart';
import 'package:secondhand_ecommerce/presentation/view_insight/widgets/insight_tab_widget.dart';

class ViewInsightPage extends StatefulWidget {
  final ProductData product;
  const ViewInsightPage({
    super.key,
    required this.product,
  });

  @override
  State<ViewInsightPage> createState() => _ViewInsightPageState();
}

class _ViewInsightPageState extends State<ViewInsightPage> {
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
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
            'Listing Insights',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: Column(
          children: [
            const InsightProductSection(),
            Container(
              color: Colors.white,
              child: TabBar(
                  onTap: (val) {
                    pageController.jumpToPage(val);
                  },
                  labelPadding: const EdgeInsets.symmetric(vertical: 8),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: MainColors.green500,
                  dividerColor: MainColors.gray300,
                  unselectedLabelStyle: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  labelStyle: MainFonts.mainFonts.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                  tabs: const [
                    InsightTabWiget(
                      icons: 'assets/icons/message-offer.svg',
                      title: 'Offers',
                      value: '10',
                    ),
                    InsightTabWiget(
                      icons: 'assets/icons/eye_outlined.svg',
                      title: 'Impressions',
                      value: '5',
                    ),
                    InsightTabWiget(
                      icons: 'assets/icons/clicks.svg',
                      title: 'Clicks',
                      value: '5',
                    ),
                  ]),
            ),
            Expanded(
              child: PageView(
                controller: pageController,
                children: const [
                  InsightOfferSection(),
                  ImpressionSection(),
                  ClicksSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
