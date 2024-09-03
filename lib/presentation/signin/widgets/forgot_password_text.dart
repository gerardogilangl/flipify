import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ForgotPasswordText extends StatelessWidget {
  const ForgotPasswordText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Text(AppLocalizations.of(context)!.forgotPasswordText,
          style: MainFonts.mainFonts.copyWith(
            fontSize: 14,
            color: MainColors.primaryPurple,
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.bold,
          )),
    );
  }
}
