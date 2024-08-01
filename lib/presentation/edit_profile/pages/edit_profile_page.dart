import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/edit_profile/widgets/edit_profile_form_field.dart';
import 'package:secondhand_ecommerce/presentation/edit_profile/widgets/edit_profile_header.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController myLocationController = TextEditingController();
  TextEditingController bioController = TextEditingController();

  @override
  void initState() {
    bioController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
      appBar: const EditProfileHeader(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(
                  top: 24,
                  bottom: 8,
                ),
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: MainColors.gray100,
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=3000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Text(
                'Change Profile Picture',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: MainColors.purple700,
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              EditProfileFormField(
                title: 'Name',
                controller: nameController,
              ),
              const SizedBox(
                height: 16,
              ),
              EditProfileFormField(
                title: 'Phone',
                controller: phoneController,
              ),
              const SizedBox(
                height: 16,
              ),
              EditProfileFormField(
                title: 'Email',
                controller: emailController,
              ),
              const SizedBox(
                height: 16,
              ),
              EditProfileFormField(
                title: 'Phone Number',
                controller: phoneNumberController,
              ),
              const SizedBox(
                height: 16,
              ),
              EditProfileFormField(
                title: 'My Location',
                controller: myLocationController,
              ),
              const SizedBox(
                height: 16,
              ),
              EditProfileFormField(
                title: 'Bio',
                controller: bioController,
                maxLength: 200,
                length: bioController.text.length,
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Member since 19 Nov 2023',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    color: MainColors.gray700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
