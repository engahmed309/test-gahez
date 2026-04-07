import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import '../../../../core/utils/constants.dart';
import '../../../auth/sign_up/presentation/manager/get_categories/get_categories_cubit.dart';
import '../manager/cubit/get_all_providers_cubit.dart';
import '../user_widgets/all_categories_row.dart';
import '../user_widgets/all_providers_list_widget.dart';
import '../user_widgets/custom_home_app_bar_widget.dart';
import '../user_widgets/featured_services_list.dart';
import '../user_widgets/row_title_text.dart';
import '../user_widgets/simple_image_slider.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      child: SafeArea(
        child: Column(
          children: [
            CustomHomeAppBar(),
            Expanded(
              child: RefreshIndicator(
                color: kPrimaryColor,
                onRefresh: () async {
                  await BlocProvider.of<GetCategoriesCubit>(
                    context,
                  ).getCategories();
                  if (context.mounted) {
                    await BlocProvider.of<GetAllProvidersCubit>(
                      context,
                    ).getAllProviders();
                  }
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: ListView(
                    children: [
                      //  ServiceSearchField(onPick: (item) {}),
                      SimpleImageSlider(),
                      RowTitleText(
                        titleTxt: context.locale.translate('our_services')!,
                        onTap: () {},
                      ),
                      AllCategoriesRow(),
                      RowTitleText(
                        titleTxt: context.locale.translate(
                          'our_premium_services',
                        )!,
                        onTap: () {},
                      ),
                      FeaturedServicesList(),
                      RowTitleText(
                        titleTxt: context.locale.translate(
                          'service_providers',
                        )!,
                        onTap: () {},
                      ),
                      // داخل أي ListView/Column:
                      AllProvidersListWidget(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
