import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';

class ProfileInformationWidget extends StatelessWidget {
  final LoginModels? login;
  const ProfileInformationWidget({
    super.key,
    required this.login,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 5),
            child: Row(
              children: [
                Text(
                  login != null
                      ? '${login!.user.firstName} ${login!.user.lastName}'
                      : 'Ben',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 4),
                  width: 20,
                  height: 20,
                  padding: const EdgeInsets.only(right: 2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: MainColors.primaryPurple,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/icons/verified-account.png',
                      width: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Member since Nov 2023',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 12,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  child: Image.asset(
                    'assets/icons/marker_outlined_black.png',
                    width: 12,
                  ),
                ),
                Text(
                  'Happy Town, Capital City',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              context.push('/user-rating');
            },
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  child: SvgPicture.asset(
                    'assets/icons/star_filled.svg',
                    width: 12,
                  ),
                ),
                Text(
                  '5.0 • Very Responsive',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
