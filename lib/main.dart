import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/utils/router.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';
import 'package:secondhand_ecommerce/presentation/on_boarding/pages/onboarding_page.dart';

void main() async {
  init();
  await Hive.initFlutter();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<LocalDatasource>(create: (_) => LocalDatasource()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        title: 'Secondhand Ecommerce',
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'), // English
          Locale('id'), // Indonesian
        ],
        theme: ThemeData(
          colorScheme:
              ColorScheme.fromSeed(seedColor: MainColors.primaryPurple),
          useMaterial3: true,
        ),
      ),
    );
  }
}
