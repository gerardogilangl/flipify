import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class UpdateDummies {
  final String status;
  final String statusName;
  final Widget descriptionText;
  final String date;

  const UpdateDummies({
    required this.status,
    required this.statusName,
    required this.descriptionText,
    required this.date,
  });

  static List<UpdateDummies> updatesList() {
    return [
      UpdateDummies(
        status: 'DELIVERED',
        statusName: 'Package Delivered',
        descriptionText: RichText(
          text: TextSpan(
            text: 'Your package ',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              color: Colors.black,
            ),
            children: <TextSpan>[
              TextSpan(
                text: ' 1234567890 ',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextSpan(
                text: 'has been delivered.',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        date: 'Wed, 3 Jan 2024, 15:00',
      ),
      UpdateDummies(
        status: 'SHIPPING',
        statusName: 'Package Shipped Out',
        descriptionText: Text(
          'Your package has been shipped out by [seller name] via [delivery options]. Click here to see order details and track your package',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        date: 'Mon, 1 Jan 2024, 17:00',
      ),
      UpdateDummies(
        status: 'CONFIRMED',
        statusName: 'Payment Confirmed',
        descriptionText: Text(
          'Your payment for this listing has been confirmed and we have notified the seller, kindly wait for your shipment information',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        date: 'Mon, 1 Jan 2024, 15:00',
      ),
    ];
  }
}
