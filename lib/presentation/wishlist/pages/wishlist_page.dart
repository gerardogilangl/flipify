import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_outlined_button.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_empty_state.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_header.dart';
import 'package:secondhand_ecommerce/presentation/wishlist/widgets/wishlist_unauthenticated_state.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: WishlistHeader(),
        body: WishlistEmptyState());
  }
}
