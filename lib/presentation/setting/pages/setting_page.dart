import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/presentation/setting/blocs/setting_bloc.dart';
import 'package:secondhand_ecommerce/presentation/setting/widgets/setting_content_gap.dart';
import 'package:secondhand_ecommerce/presentation/setting/widgets/setting_header.dart';
import 'package:secondhand_ecommerce/presentation/setting/widgets/setting_menu.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  late SettingBloc settingBloc;
  String locale = 'en';

  @override
  void initState() {
    setState(() {
      settingBloc =
          SettingBloc(localDatasource: context.read<LocalDatasource>())
            ..add(FetchSettingResource());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SettingBloc>(
      create: (context) => settingBloc..add(FetchSettingResource()),
      child: BlocConsumer<SettingBloc, SettingState>(
        listener: (context, state) {
          if (state is SignoutUserSuccess) {
            context.pushReplacement('/');
          }
          if (state is FetchSettingResourceSuccess) {
            setState(() {
              locale = state.locale;
            });
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: MainColors.gray50,
            appBar: const SettingHeader(),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SettingMenu(
                    icon: 'assets/bottomnav/userbox.svg',
                    title: AppLocalizations.of(context)!.editProfileText,
                    onTap: () {
                      context.push('/edit-profile');
                    },
                  ),
                  SettingMenu(
                    icon: 'assets/icons/home-outlined.svg',
                    title: AppLocalizations.of(context)!.myAddressListText,
                    onTap: () {
                      context.push('/delivery-address');
                    },
                  ),
                  SettingMenu(
                    icon: 'assets/icons/globe.svg',
                    title: AppLocalizations.of(context)!.languageText,
                    onTap: () {
                      context.push('/language', extra: {'locale': locale});
                    },
                    desc: locale == 'en' ? 'English' : 'Indonesia',
                  ),
                  SettingMenu(
                    icon: 'assets/icons/notifications.svg',
                    title: AppLocalizations.of(context)!.notificationText,
                    onTap: () {},
                  ),
                  const SettingContentGap(),
                  SettingMenu(
                    icon: 'assets/icons/lock-keyhole.svg',
                    title: AppLocalizations.of(context)!.changePasswordText,
                    onTap: () {},
                  ),
                  SettingMenu(
                    icon: 'assets/icons/slash-circle.svg',
                    title: AppLocalizations.of(context)!.blockedText,
                    onTap: () {},
                    desc: '8 ${AppLocalizations.of(context)!.usersText}',
                  ),
                  SettingMenu(
                    icon: 'assets/icons/trash.svg',
                    title: AppLocalizations.of(context)!
                        .requestAccountDeletionText,
                    onTap: () {},
                    hideArrow: true,
                  ),
                  const SettingContentGap(),
                  SettingMenu(
                    icon: 'assets/icons/annotation-info.svg',
                    title: AppLocalizations.of(context)!.helpCenterText,
                    onTap: () {},
                  ),
                  SettingMenu(
                    icon: 'assets/icons/annotation-question.svg',
                    title: 'FAQ',
                    onTap: () {},
                  ),
                  SettingMenu(
                    icon: 'assets/icons/headphones.svg',
                    title: AppLocalizations.of(context)!.ourCustomerServiceText,
                    onTap: () {},
                  ),
                  const SettingContentGap(),
                  InkWell(
                    onTap: () {
                      settingBloc.add(SignoutUser());
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 24),
                      width: MediaQuery.of(context).size.width,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context)!.signoutText,
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: MainColors.red500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    'App version 1.0',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      color: MainColors.gray700,
                    ),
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
