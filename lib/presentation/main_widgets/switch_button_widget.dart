import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';

class SwitchButtonWidget extends StatelessWidget {
  final Function() onTap;
  final bool isEnabled;
  const SwitchButtonWidget({
    super.key,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        padding: const EdgeInsets.all(2),
        width: 50,
        height: 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: isEnabled
              ? MainColors.activeSwitchGreen
              : MainColors.inactiveSwitchGray.withOpacity(.16),
        ),
        duration: Duration(milliseconds: 1000),
        child: Row(
          mainAxisAlignment:
              isEnabled ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            Container(
              width: 27,
              height: 27,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 0),
                    color: Colors.black.withOpacity(.04),
                    spreadRadius: 1,
                  ),
                  BoxShadow(
                    offset: const Offset(0, 3),
                    color: Colors.black.withOpacity(.15),
                    blurRadius: 8,
                  ),
                  BoxShadow(
                    offset: const Offset(0, 3),
                    color: Colors.black.withOpacity(.06),
                    blurRadius: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
