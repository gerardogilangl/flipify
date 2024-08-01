import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/widgets/delivery_address_bottom_widget.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';

class AddDeliveryAddressPage extends StatefulWidget {
  const AddDeliveryAddressPage({super.key});

  @override
  State<AddDeliveryAddressPage> createState() => _AddDeliveryAddressPageState();
}

class _AddDeliveryAddressPageState extends State<AddDeliveryAddressPage> {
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
          'Delivery Address',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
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
                      label: 'Input your name',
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
                      'Phone',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      prefixIcon: Container(
                        margin: const EdgeInsets.only(top: 16, left: 16),
                        child: Text(
                          '+62',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            color: MainColors.gray900,
                          ),
                        ),
                      ),
                      label: 'Input your phone number',
                      type: TextInputType.phone,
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
                      'Email',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your email address',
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
                      'City',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your city, district, and subdistrict',
                      type: TextInputType.name,
                      suffixIcon: const Icon(
                        Icons.search,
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
                      'Postal Code',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your post code',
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
                      'Delivery Address',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input your delivery address',
                      type: TextInputType.name,
                      maxLines: 2,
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
                      'Delivery Notes (optional)',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: MainColors.gray900,
                      ),
                    ),
                    MainFormfieldWidget(
                      label: 'Input notes for courier',
                      type: TextInputType.name,
                      maxLines: 2,
                      controller: TextEditingController(),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DeliveryAddressBottomWidget(),
    );
  }
}
