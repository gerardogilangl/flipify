import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/language_models/language_models.dart';

class LanguageCardWidget extends StatelessWidget {
  final LanguageModels item;
  final LanguageModels selectedLanguage;
  final Function(LanguageModels item) onLanguageTap;
  const LanguageCardWidget({
    super.key,
    required this.item,
    required this.onLanguageTap,
    required this.selectedLanguage,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onLanguageTap(item);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: .5),
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 20,
                  height: 15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    border: Border.all(
                      color: MainColors.gray300,
                    ),
                    image: DecorationImage(
                      image: AssetImage(
                        item.image,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Text(
                  item.title,
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: MainColors.primaryPurple,
                  width: selectedLanguage == item ? 5 : 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
