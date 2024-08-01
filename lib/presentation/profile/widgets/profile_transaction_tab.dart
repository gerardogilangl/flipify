import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_transaction_button.dart';

class ProfileTransactionTab extends StatelessWidget {
  const ProfileTransactionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        children: [
          ProfileTransactionButton(
            icon: 'assets/icons/coins.svg',
            title: 'My Earnings',
            onTap: () {
              context.push('/my-earnings');
            },
          ),
          const SizedBox(
            height: 16,
          ),
          ProfileTransactionButton(
            icon: 'assets/icons/shopping-bag.svg',
            title: 'My Orders',
            onTap: () {
              context.push('/my-order');
            },
          ),
        ],
      ),
    );
  }
}
