import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/utils/router.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/pages/onboarding_page.dart';

void main() {
  init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      title: 'Secondhand Ecommerce',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: MainColors.primaryPurple),
        useMaterial3: true,
      ),
    );
  }
}
