import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';

class ProductDetailActionSheet {
  static void showProductDetailActionSheet(
    BuildContext context, {
    required Function() onShareTap,
  }) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) {
        return CupertinoActionSheet(
          actions: <CupertinoActionSheetAction>[
            CupertinoActionSheetAction(
              onPressed: () {
                context.pop();
              },
              child: const Text(
                'Edit Listing',
                style: TextStyle(
                  color: MainColors.cupertinoBlue,
                ),
              ),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                context.pop();
                onShareTap();
              },
              child: const Text(
                'Share Listing',
                style: TextStyle(
                  color: MainColors.cupertinoBlue,
                ),
              ),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Delete Listing',
                style: TextStyle(
                  color: Color(0xFFFF3B30),
                ),
              ),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () {
              context.pop();
            },
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: MainColors.cupertinoBlue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      },
    );
  }
}
