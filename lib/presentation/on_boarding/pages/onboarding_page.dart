import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/widgets/onboarding_button_widget.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/widgets/onboarding_centered_content_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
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
                  title: 'Shop Now',
                  onTap: () {
                    context.push('/shop-now');
                  },
                ),
                const SizedBox(
                  height: 16,
                ),
                OnBoardingButtonWidget(
                  backgroundColor: MainColors.darkenGray,
                  title: 'Start Selling',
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
  }
}
