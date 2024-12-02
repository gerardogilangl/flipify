import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/add_delivery_address/blocs/add_delivery_address_bloc.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/widgets/delivery_address_bottom_widget.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/loading_dialog.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/failure_snackbar.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/success_snackbar.dart';

class AddDeliveryAddressPage extends StatefulWidget {
  const AddDeliveryAddressPage({super.key});

  @override
  State<AddDeliveryAddressPage> createState() => _AddDeliveryAddressPageState();
}

class _AddDeliveryAddressPageState extends State<AddDeliveryAddressPage> {
  var addDeliveryAddressBloc = AddDeliveryAddressBloc();
  bool isSubmit = false;
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController postalController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => addDeliveryAddressBloc,
      child: BlocConsumer<AddDeliveryAddressBloc, AddDeliveryAddressState>(
        listener: (context, state) {
          if (state is SubmitDeliveryAddressLoading) {
            LoadingDialog.showLoadingDialog(context);
            setState(() {
              isSubmit = true;
            });
          }
          if (state is SubmitDeliveryAddressFailure) {
            context.pop();
            FailureSnackbar.showFailureSnackbar(context, title: state.message);
            setState(() {
              isSubmit = false;
            });
          }
          if (state is SubmitDeliveryAddressSuccess) {
            context.pop();
            context.pushReplacement('/delivery-address');
            SuccessSnackbar.showSuccessSnackbar(context,
                title: 'Address has been successfully!');
            setState(() {
              isSubmit = false;
            });
          }
        },
        builder: (context, state) {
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
                            controller: nameController,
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
                            controller: phoneController,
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
                            controller: emailController,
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
                            controller: cityController,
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
                            controller: postalController,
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
                            controller: addressController,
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
                            controller: notesController,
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
            bottomNavigationBar: DeliveryAddressBottomWidget(
              onTap: !isSubmit
                  ? () {
                      addDeliveryAddressBloc.add(SubmitDeliveryAddress(
                          name: nameController.text,
                          phone: phoneController.text,
                          email: emailController.text,
                          city: cityController.text,
                          postalCode: postalController.text,
                          address: addressController.text,
                          notes: notesController.text,
                          latitude: null,
                          longitude: null));
                    }
                  : null,
            ),
          );
        },
      ),
    );
  }
}
