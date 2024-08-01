import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';

class AttachmentActionSheet {
  static void showAttachmentActionSheet(
    BuildContext context, {
    required Function() onCameraTap,
    required Function() onGalleryTap,
  }) {
    showCupertinoModalPopup<void>(
        context: context,
        builder: (BuildContext context) {
          return CupertinoActionSheet(
            actions: <CupertinoActionSheetAction>[
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                  onCameraTap();
                },
                child: const Text(
                  'Camera',
                  style: TextStyle(
                    color: MainColors.cupertinoBlue,
                  ),
                ),
              ),
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                  onGalleryTap();
                },
                child: const Text(
                  'Photo & video library',
                  style: TextStyle(
                    color: MainColors.cupertinoBlue,
                  ),
                ),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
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
        });
  }
}
