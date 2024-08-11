import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';

class PlayButtonWidget extends StatelessWidget {
  final Function() onTap;
  const PlayButtonWidget({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: MainColors.gray50.withOpacity(.8),
          ),
          child: Center(
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: MainColors.gray500, width: 4),
              ),
              child: const Center(
                child: Icon(
                  Icons.play_arrow,
                  color: MainColors.gray500,
                  size: 30,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
