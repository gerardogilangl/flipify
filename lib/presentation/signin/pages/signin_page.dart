import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_form_field.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/signin/blocs/signin_bloc.dart';
import 'package:secondhand_ecommerce/presentation/signin/widgets/dont_have_account_text.dart';
import 'package:secondhand_ecommerce/presentation/signin/widgets/forgot_password_text.dart';
import 'package:secondhand_ecommerce/presentation/signin/widgets/signin_header_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/failure_snackbar.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  bool isObscure = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late SigninBloc signinBloc;

  @override
  void initState() {
    super.initState();
    setState(() {
      signinBloc = SigninBloc(localDatasource: context.read<LocalDatasource>());
      emailController.addListener(() {
        setState(() {});
      });
      passwordController.addListener(() {
        setState(() {});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => signinBloc,
      child: BlocConsumer<SigninBloc, SigninState>(
        listener: (context, state) {
          print(state);
          if (state is RequestLoginSuccess) {
            context.pushReplacement('/');
          }
          if (state is RequestLoginFailure) {
            FailureSnackbar.showFailureSnackbar(context, title: state.message);
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: const SigninHeaderWidget(),
            body: Container(
              margin: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  MainFormfieldWidget(
                    label: AppLocalizations.of(context)!.emailText,
                    type: TextInputType.emailAddress,
                    controller: emailController,
                  ),
                  MainFormfieldWidget(
                    label: AppLocalizations.of(context)!.passwordText,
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
                    isEnabled: emailController.text.isNotEmpty &&
                        passwordController.text.isNotEmpty,
                    title: AppLocalizations.of(context)!.loginText,
                    onPressed: () {
                      signinBloc.add(RequestLogin(
                          password: passwordController.text,
                          username: emailController.text));
                    },
                  ),
                  DontHaveAccountText(
                    onTap: () {
                      context.push('/sign-up');
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
