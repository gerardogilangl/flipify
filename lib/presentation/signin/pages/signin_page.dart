import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/signin/widgets/dont_have_account_text.dart';
import 'package:secondhand_ecommerce/presentation/signin/widgets/forgot_password_text.dart';
import 'package:secondhand_ecommerce/presentation/signin/widgets/signin_header_widget.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  bool isObscure = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const SigninHeaderWidget(),
      body: Container(
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            MainFormfieldWidget(
              label: 'Email',
              type: TextInputType.emailAddress,
              controller: emailController,
            ),
            MainFormfieldWidget(
              label: 'Password',
              controller: passwordController,
              type: TextInputType.visiblePassword,
              isObscure: isObscure,
              onObscureTap: () {
                setState(() {
                  isObscure = !isObscure;
                });
              },
            ),
            const ForgotPasswordText(),
            MainSubmitButton(
              isEnabled: false,
              title: 'Login',
              onPressed: () {},
            ),
            const DontHaveAccountText(),
          ],
        ),
      ),
    );
  }
}
