import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';

class WishlistEmptyState extends StatelessWidget {
  const WishlistEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/wishlist/wishlist_vector.png',
            width: MediaQuery.of(context).size.width / 4,
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 50),
            child: Text(
              'Add your favorite item into wishlist.',
              textAlign: TextAlign.center,
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          MainSubmitButton(
            isEnabled: true,
            title: 'Explore products',
            onPressed: () {
              context.pop();
            },
          ),
        ],
      ),
    );
  }
}
