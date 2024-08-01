import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class EditProfileHeader extends StatelessWidget implements PreferredSizeWidget {
  const EditProfileHeader({super.key});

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
        'Edit Profile',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        ),
      ),
    );
  }
}
