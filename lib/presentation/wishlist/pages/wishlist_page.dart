import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_outlined_button.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_card.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_empty_state.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_header.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_unauthenticated_state.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/wishlist_bloc/wishlist_bloc.dart';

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
              return Center(child: CircularProgressIndicator());
            },
          )),
    );
  }
}
