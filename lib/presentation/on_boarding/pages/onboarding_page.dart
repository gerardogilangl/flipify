import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/blocs/onboarding_bloc.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/widgets/onboarding_button_widget.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/widgets/onboarding_centered_content_widget.dart';
import 'package:secondhand_ecommerce/presentation/shop/pages/shop_page.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late OnboardingBloc onboardingBloc;

  @override
  void initState() {
    onboardingBloc =
        OnboardingBloc(localDatasource: context.read<LocalDatasource>())
          ..add(OnboardingInit());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => onboardingBloc,
      child: BlocConsumer<OnboardingBloc, OnboardingState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is OnboardingInitAuthenticated) {
            return ShopPage();
          }
          return Scaffold(
            body: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/onboarding/background.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const OnboardingCenteredContentWidget(),
                  Column(
                    children: [
                      OnBoardingButtonWidget(
                        backgroundColor: MainColors.primaryPurple,
                        title: AppLocalizations.of(context)!.shopNowText,
                        onTap: () {
                          context.push('/shop-now');
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      OnBoardingButtonWidget(
                        backgroundColor: MainColors.darkenGray,
                        title: AppLocalizations.of(context)!.startSellingText,
                        onTap: () {
                          context.push('/sign-up');
                        },
                      ),
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 7.5,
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
