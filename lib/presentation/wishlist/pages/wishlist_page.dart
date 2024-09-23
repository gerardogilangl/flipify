import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_outlined_button.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/shop/pages/shop_shimmer_page.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_card.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_empty_state.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_header.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_unauthenticated_state.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/wishlist_bloc/wishlist_bloc.dart';
import 'package:shimmer/shimmer.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  WishlistBloc wishlistBloc = WishlistBloc();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => wishlistBloc..add(FetchWishlistResource()),
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: const WishlistHeader(),
          body: BlocConsumer<WishlistBloc, WishlistState>(
            listener: (context, state) {
              print(state);
            },
            builder: (context, state) {
              if (state is FetchWishlistResourceSuccess) {
                if (state.wishlist.products.isEmpty) {
                  return WishlistEmptyState();
                }
                return SingleChildScrollView(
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
                      children:
                          state.wishlist.products.reversed.toList().map((e) {
                        return ProductCard(
                          productData: e,
                        );
                      }).toList(),
                    ),
                  ),
                );
              }
              return Center(
                child: Wrap(
                  runAlignment: WrapAlignment.start,
                  alignment: WrapAlignment.start,
                  verticalDirection: VerticalDirection.down,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  spacing: 16,
                  runSpacing: 16,
                  children: ProductDummies.productList().map((e) {
                    return Container(
                      width: MediaQuery.of(context).size.width / 2.3,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                        border: Border.all(color: MainColors.gray60),
                        boxShadow: [
                          BoxShadow(
                            offset: const Offset(0, 1.27),
                            color: Colors.black.withOpacity(.12),
                            blurRadius: 2.54,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              height: MediaQuery.of(context).size.height / 4.5,
                              width: MediaQuery.of(context).size.width / 2.3,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    width:
                                        MediaQuery.of(context).size.width / 5,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[400],
                                    ),
                                  ),
                                ),
                                Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        top: 5, bottom: 5),
                                    width:
                                        MediaQuery.of(context).size.width / 4,
                                    height: 14,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[400],
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(right: 4),
                                      child: Image.asset(
                                        'assets/icons/marker_outlined_black.png',
                                        width: 16,
                                      ),
                                    ),
                                    Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        margin: const EdgeInsets.only(top: 5),
                                        width:
                                            MediaQuery.of(context).size.width /
                                                6,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[400],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          )),
    );
  }
}
