import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_outlined_button.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';

class WishlistUnauthenticatedState extends StatelessWidget {
  const WishlistUnauthenticatedState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/wishlist/wishlist_vector.png',
            width: MediaQuery.of(context).size.width / 4,
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 50),
            child: Text(
              'You need an account\nto add item into wishlist.',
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
            title: 'Login',
            onPressed: () {
              context.push('/sign-in');
            },
          ),
          const SizedBox(
            height: 16,
          ),
          MainOutlinedButton(
            title: 'I don’t have an account',
            onPressed: () {
              context.push('/sign-up');
            },
          ),
        ],
      ),
    );
  }
}
