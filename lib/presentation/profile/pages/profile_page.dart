import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/profile/blocs/profile_bloc.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_information_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_listing_tab.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_new_order_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_tabbar_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_top_widget.dart';
import 'package:secondhand_ecommerce/presentation/profile/widgets/profile_transaction_tab.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentIndex = 0;
  late ProfileBloc profileBloc;

  @override
  void initState() {
    super.initState();
    setState(() {
      profileBloc =
          ProfileBloc(localDatasource: context.read<LocalDatasource>())
            ..add(FetchProfileResources());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => profileBloc,
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          print(state);
        },
        builder: (context, state) {
          if (state is FetchProfileResourcesSuccess) {
            return DefaultTabController(
              length: 2,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProfileTopWidget(
                      login: state.login,
                    ),
                    ProfileInformationWidget(
                      login: state.login,
                    ),
                    const ProfileNewOrderWidget(),
                    ProfileTabbarWidget(
                      onTabChanged: (val) {
                        setState(() {
                          currentIndex = val;
                        });
                      },
                    ),
                    IndexedStack(
                      index: currentIndex,
                      children: [
                        ProfileListingTab(
                          products: state.products,
                        ),
                        const ProfileTransactionTab(),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }

          return Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
