import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/utils/router.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/firebase_options.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:secondhand_ecommerce/presentation/translation_bloc/translation_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  init();

  await Hive.initFlutter();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  var translationBloc = TranslationBloc();
  String locale = 'en';

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<LocalDatasource>(create: (_) => LocalDatasource()),
      ],
      child: BlocProvider(
        create: (context) => translationBloc..add(FetchTranslation()),
        child: BlocConsumer<TranslationBloc, TranslationState>(
          listener: (context, state) {
            if (state is FetchTranslationSuccess) {
              locale = state.locale;
            }
          },
          builder: (context, state) {
            return MaterialApp.router(
              routerConfig: router,
              locale: Locale(locale),
              title: 'Secondhand Ecommerce',
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: ThemeData(
                colorScheme:
                    ColorScheme.fromSeed(seedColor: MainColors.primaryPurple),
                useMaterial3: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
