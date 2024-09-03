import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignupAppbar extends StatelessWidget implements PreferredSizeWidget {
  const SignupAppbar({super.key});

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
          size: 15,
          color: Colors.black,
        ),
      ),
      title: Text(
        AppLocalizations.of(context)!.signupText,
        style: MainFonts.mainFonts.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}
