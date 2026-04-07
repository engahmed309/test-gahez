import 'package:flutter/material.dart';
import 'package:gahez_egypt/features/home/presentation/user_widgets/all_categories_row.dart';

import '../../../home/presentation/user_widgets/custom_home_app_bar_widget.dart';
import '../../../home/presentation/user_widgets/home_search_bar.dart';

class AllServicesScreen extends StatelessWidget {
  const AllServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomHomeAppBar(title: "الخدمات"),

        ServiceSearchField(onPick: (item) {}),
        SizedBox(height: 16),
        AllCategoriesRow(isSimpleRow: true),
      ],
    );
  }
}
