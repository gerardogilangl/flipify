import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/bottom_nav_menu/bottom_nav_menu.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/chat/pages/chat_page.dart';
import 'package:secondhand_ecommerce/presentation/chat/widgets/chat_header.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/profile/pages/profile_page.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_header.dart';
import 'package:secondhand_ecommerce/presentation/shop/blocs/shop_bloc.dart';
import 'package:secondhand_ecommerce/presentation/shop/pages/shop_shimmer_page.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_bottom_navbar_widget.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_card.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_header.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_shimmer_header.dart';
import 'package:secondhand_ecommerce/presentation/update/pages/update_page.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/failure_snackbar.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/success_snackbar.dart';
import 'package:shimmer/shimmer.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  late ShopBloc shopBloc;
  List<String> data = ['1', '2', '3', '4', '5', '6'];
  BottomNavMenu activeBottomNav = BottomNavMenu.bottomNavList().first;
  PageController pageController = PageController();
  RefreshController refreshController = RefreshController();
  LoginModels? login;
  List<ProductData> productsList = [];
  String selectedCondition = '';

  @override
  void initState() {
    super.initState();
    setState(() {
      shopBloc = ShopBloc(localDatasource: context.read<LocalDatasource>())
        ..add(FetchShopResources(selectedCondition: selectedCondition));
      Future.delayed(const Duration(milliseconds: 100)).then((e) {
        shopBloc.add(FetchShopResources(selectedCondition: selectedCondition));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => shopBloc,
      child: BlocConsumer<ShopBloc, ShopState>(
        listener: (context, state) {
          print(state);
          if (state is FetchShopResourcesSuccess) {
            setState(() {
              login = state.login;
              refreshController.refreshCompleted();
            });
          }
          if (state is AddWishlistSuccess) {
            SuccessSnackbar.showSuccessSnackbar(context,
                title: 'Wishlist has been added.');
          }
          if (state is AddWishlistFailure) {
            FailureSnackbar.showFailureSnackbar(context, title: state.message);
          }
        },
        builder: (context, state) {
          if (state is FetchShopResourcesLoading) {
            return const ShopShimmerPage();
          }
          if (state is FetchShopResourcesSuccess) {
            return Scaffold(
                backgroundColor: Colors.white,
                appBar: activeBottomNav.title == 'Chat'
                    ? const ChatHeader()
                    : activeBottomNav.title == 'Profile'
                        ? const ProfileHeader()
                        : activeBottomNav.title == 'Updates'
                            ? null
                            : ShopHeader(
                                location: state.location,
                                onFilterCondition: (String val) {
                                  print(val);
                                  setState(() {
                                    selectedCondition = val;
                                  });
                                  shopBloc.add(FetchShopResources(
                                      selectedCondition: selectedCondition));
                                  context.pop();
                                },
                                selectedCondition: selectedCondition,
                              ),
                body: PageView(
                  controller: pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    SmartRefresher(
                      enablePullDown: true,
                      enablePullUp: false,
                      controller: refreshController,
                      onRefresh: () {
                        shopBloc.add(FetchShopResources(
                            selectedCondition: selectedCondition));
                      },
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          child: Wrap(
                            runAlignment: WrapAlignment.start,
                            alignment: WrapAlignment.start,
                            verticalDirection: VerticalDirection.down,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            spacing: 16,
                            runSpacing: 16,
                            children: state.products.products.reversed
                                .toList()
                                .map((e) {
                              return ProductCard(
                                productData: e,
                                onWishlistTap: login != null &&
                                        e.seller.sellerPid == login!.pid
                                    ? null
                                    : () {
                                        context
                                            .read<ShopBloc>()
                                            .add(AddWishlist(
                                              id: e.id.toString(),
                                              location: state.location,
                                              products: state.products,
                                            ));
                                      },
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                    const ChatPage(),
                    const UpdatePage(),
                    const ProfilePage(),
                  ],
                ),
                bottomNavigationBar: ShopBottomNavbarWidget(
                  activeBottomNav: activeBottomNav,
                  onBottomNavTap: (val) {
                    if (val.title != 'Home') {
                      if (login == null) {
                        context.push('/sign-in');
                      } else if (login != null && val.title == 'Upload') {
                        context.push('/add-product');
                      } else {
                        setState(() {
                          activeBottomNav = val;
                          pageController.animateToPage(val.index,
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeIn);
                        });
                      }
                    } else {
                      setState(() {
                        activeBottomNav = val;
                        pageController.animateToPage(val.index,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeIn);
                      });
                    }
                  },
                ));
          }
          return ShopShimmerPage();
        },
      ),
    );
  }
}
