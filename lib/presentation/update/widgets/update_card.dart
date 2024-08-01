import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/update_dummies/update_dummies.dart';

class UpdateCard extends StatelessWidget {
  final UpdateDummies data;
  const UpdateCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      width: MediaQuery.of(context).size.width,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: MainColors.gray300,
                  ),
                  image: const DecorationImage(
                    image: AssetImage(
                      'assets/shop/racket.png',
                    ),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.statusName,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: data.descriptionText,
                    ),
                    Text(
                      data.date,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 12,
                        color: MainColors.gray500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
          ),
        ],
      ),
    );
  }
}
