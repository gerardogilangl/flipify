import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ProfileHeader extends StatelessWidget implements PreferredSizeWidget {
  const ProfileHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      automaticallyImplyLeading: false,
      title: Text(
        'My Profile',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        InkWell(
          onTap: () {
            context.push('/setting');
          },
          child: Container(
              margin: const EdgeInsets.only(right: 16),
              child: SvgPicture.asset('assets/icons/settings-01.svg')),
        )
      ],
    );
  }
}
