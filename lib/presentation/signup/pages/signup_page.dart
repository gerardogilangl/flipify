import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/form_helper.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/signup/blocs/signup_bloc.dart';
import 'package:secondhand_ecommerce/presentation/signup/widgets/password_strength_indicator.dart';
import 'package:secondhand_ecommerce/presentation/signup/widgets/password_valid_indicator.dart';
import 'package:secondhand_ecommerce/presentation/signup/widgets/signup_appbar.dart';

import 'package:secondhand_ecommerce/presentation/signup/widgets/signup_terms_text.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool isObscure = true;
  bool isPassword8Char = false;
  bool isNotIncludeNameEmail = false;
  bool isContainSymbolNumber = false;
  bool isNotContainSpace = false;

  bool isPasswordStrong = false;

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  late SignupBloc signupBloc;

  @override
  void initState() {
    setState(() {
      signupBloc = SignupBloc(localDatasource: context.read<LocalDatasource>());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => signupBloc,
      child: BlocConsumer<SignupBloc, SignupState>(
        listener: (context, state) {
          print(state);
          if (state is SignupRequestSigninSuccess) {
            context.push('/shop-now');
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: const SignupAppbar(),
            body: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      MainFormfieldWidget(
                        label: 'First Name',
                        type: TextInputType.name,
                        controller: firstNameController,
                      ),
                      MainFormfieldWidget(
                        label: 'Last Name',
                        type: TextInputType.name,
                        controller: lastNameController,
                      ),
                      MainFormfieldWidget(
                        label: 'Email',
                        type: TextInputType.name,
                        controller: emailController,
                      ),
                      MainFormfieldWidget(
                        label: 'Password',
                        onChanged: (val) {
                          is8charChecker(val);
                          isContainsEmailNameChecker(val);
                          isContainsSymbolNumberChecker(val);
                          isContainSpaceChecker(val);

                          if (isPassword8Char &&
                              isNotIncludeNameEmail &&
                              isContainSymbolNumber &&
                              isNotContainSpace) {
                            setState(() {
                              isPasswordStrong = true;
                            });
                          } else {
                            isPasswordStrong = false;
                          }
                        },
                        controller: passwordController,
                        type: TextInputType.visiblePassword,
                        isObscure: isObscure,
                        onObscureTap: () {
                          setState(() {
                            isObscure = !isObscure;
                          });
                        },
                      ),
                      PasswordStrengthIndicator(
                        isPasswordStrong: isPasswordStrong,
                      ),
                      if (!isPasswordStrong)
                        Column(
                          children: [
                            PasswordValidIndicator(
                              title: 'Must be at least 8 characters',
                              isValid: isPassword8Char,
                            ),
                            PasswordValidIndicator(
                              title:
                                  'Can not include your name or email address',
                              isValid: isNotIncludeNameEmail,
                            ),
                            PasswordValidIndicator(
                              title: 'Must have at least one symbol or number',
                              isValid: isContainSymbolNumber,
                            ),
                            PasswordValidIndicator(
                              title: 'Can not contain spaces',
                              isValid: isNotContainSpace,
                            ),
                          ],
                        )
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SignupTermsText(),
                      const SizedBox(
                        height: 16,
                      ),
                      MainSubmitButton(
                        isEnabled: firstNameController.text.isNotEmpty &&
                            lastNameController.text.isNotEmpty &&
                            emailController.text.isNotEmpty &&
                            passwordController.text.isNotEmpty &&
                            isPasswordStrong,
                        title: 'Agree and continue',
                        onPressed: () {
                          signupBloc.add(RequestSignup(
                            firstName: firstNameController.text,
                            lastName: lastNameController.text,
                            email: emailController.text,
                            password: passwordController.text,
                          ));
                        },
                      ),
                      InkWell(
                        onTap: () {
                          context.push('/sign-in');
                        },
                        child: Container(
                          margin: const EdgeInsets.only(top: 16, bottom: 45),
                          child: Center(
                            child: RichText(
                              text: TextSpan(
                                text: 'Have an account? ',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                      text: 'Login',
                                      style: MainFonts.mainFonts.copyWith(
                                        fontSize: 12,
                                        color: MainColors.primaryPurple,
                                        decoration: TextDecoration.underline,
                                        fontWeight: FontWeight.bold,
                                      )),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void is8charChecker(val) {
    if (val.length >= 8) {
      setState(() {
        isPassword8Char = true;
      });
    } else {
      setState(() {
        isPassword8Char = false;
      });
    }
  }

  void isContainsEmailNameChecker(val) {
    if (val.contains(firstNameController.text) ||
        val.contains(lastNameController.text) ||
        val.contains(emailController.text)) {
      setState(() {
        isNotIncludeNameEmail = false;
      });
    } else {
      setState(() {
        isNotIncludeNameEmail = true;
      });
    }
  }

  void isContainsSymbolNumberChecker(val) {
    if (FormHelper.hasNumberAndString(val)) {
      setState(() {
        isContainSymbolNumber = true;
      });
    } else {
      isContainSymbolNumber = false;
    }
  }

  void isContainSpaceChecker(val) {
    setState(() {
      if (val.contains(' ')) {
        isNotContainSpace = false;
      } else {
        isNotContainSpace = true;
      }
    });
  }
}
