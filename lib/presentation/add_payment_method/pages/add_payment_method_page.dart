import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/switch_button_widget.dart';

class AddPaymentMethodPage extends StatefulWidget {
  const AddPaymentMethodPage({super.key});

  @override
  State<AddPaymentMethodPage> createState() => _AddPaymentMethodPageState();
}

class _AddPaymentMethodPageState extends State<AddPaymentMethodPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: const Icon(
            Icons.arrow_back_ios,
            size: 16,
            color: Colors.black,
          ),
        ),
        title: Text(
          'Link Bank Transfer',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Name',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: MainColors.gray900,
                    ),
                  ),
                  MainFormfieldWidget(
                    label: 'Input your bank account name',
                    type: TextInputType.name,
                    controller: TextEditingController(),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bank Name',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: MainColors.gray900,
                    ),
                  ),
                  MainFormfieldWidget(
                    label: '- Select bank account -',
                    type: TextInputType.name,
                    suffixIcon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: MainColors.primaryGray,
                    ),
                    controller: TextEditingController(),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bank Account Number',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: MainColors.gray900,
                    ),
                  ),
                  MainFormfieldWidget(
                    label: 'Input your bank account number',
                    type: TextInputType.name,
                    controller: TextEditingController(),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Set as default account',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                SwitchButtonWidget(isEnabled: true, onTap: () {}),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -2),
                  blurRadius: 10,
                  color: Colors.black.withOpacity(.1),
                )
              ],
            ),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  minimumSize: Size(MediaQuery.of(context).size.width, 45),
                  backgroundColor: MainColors.primaryPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  )),
              child: Text(
                'Submit',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
