import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OnboardingCenteredContentWidget extends StatelessWidget {
  const OnboardingCenteredContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Logo',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 60,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        Text(
          AppLocalizations.of(context)!.onBoardTitleText,
          textAlign: TextAlign.center,
          style: MainFonts.mainFonts.copyWith(
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        const SizedBox(
          height: 100,
        ),
      ],
    );
  }
}
