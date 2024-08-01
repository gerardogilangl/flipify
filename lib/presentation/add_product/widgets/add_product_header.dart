import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class AddProductHeader extends StatelessWidget implements PreferredSizeWidget {
  const AddProductHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
        'Add product detail',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}
