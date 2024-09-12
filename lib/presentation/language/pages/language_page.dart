import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/language_models/language_models.dart';
import 'package:secondhand_ecommerce/presentation/language/widgets/language_bottom_nav_widget.dart';
import 'package:secondhand_ecommerce/presentation/language/widgets/language_card_widget.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/radio_button_widget.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  LanguageModels selectedLanguage = LanguageModels.listLanguage().first;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.white,
        leading: const Icon(
          Icons.arrow_back_ios,
          size: 16,
          color: Colors.black,
        ),
        title: Text(
          'Select Language',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: LanguageModels.listLanguage().length,
        itemBuilder: (context, index) {
          var item = LanguageModels.listLanguage()[index];
          return LanguageCardWidget(
            item: item,
            selectedLanguage: selectedLanguage,
            onLanguageTap: (val) {
              setState(() {
                selectedLanguage = val;
              });
            },
          );
        },
      ),
      bottomNavigationBar: LanguageBottomNavWidget(),
    );
  }
}
