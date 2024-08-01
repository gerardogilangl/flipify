import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';

class SettingContentGap extends StatelessWidget {
  const SettingContentGap({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 30,
      color: MainColors.gray50,
    );
  }
}
