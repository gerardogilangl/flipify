import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';

class ProfileTopWidget extends StatefulWidget {
  final LoginModels? login;
  const ProfileTopWidget({
    super.key,
    required this.login,
  });

  @override
  State<ProfileTopWidget> createState() => _ProfileTopWidgetState();
}

class _ProfileTopWidgetState extends State<ProfileTopWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: IntrinsicHeight(
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 30),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MainColors.gray300,
                image: DecorationImage(
                  image: widget.login != null
                      ? NetworkImage(widget.login!.user.profilePicture)
                      : const NetworkImage(
                          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=3387&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Column(
              children: [
                Text(
                  '10',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'All Listing',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              width: 1,
              color: MainColors.gray300,
            ),
            Column(
              children: [
                Text(
                  '5',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Available',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.only(left: 22, right: 35),
              width: 1,
              color: MainColors.gray300,
            ),
            Column(
              children: [
                Text(
                  '5',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Sold',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
