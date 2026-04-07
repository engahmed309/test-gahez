// all_categories_row.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import '../../../auth/sign_up/presentation/manager/get_categories/get_categories_cubit.dart';

class AllCategoriesRow extends StatelessWidget {
  const AllCategoriesRow({super.key, this.isSimpleRow});
  final bool? isSimpleRow;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCategoriesCubit, GetCategoriesState>(
      builder: (context, state) {
        if (state is GetCategoriesLoading) {
          return SizedBox(
            height: 80,
            child: Center(
              child: Text(context.locale.translate("loading") ?? "Loading..."),
            ),
          );
        } else if (state is GetCategoriesFailed) {
          return Text(state.message);
        } else if (state is GetCategoriesSuccessful) {
          final categories = state.categories.data ?? [];

          // === صف بسيط (Badges) مع تمييز بالـ border بدل ملء الخلفية ===
          if (isSimpleRow == true) {
            return SizedBox(
              height: 85,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double itemWidth =
                      constraints.maxWidth / 5; // لأنك حددت 5 فقط

                  if (itemWidth < 60) {
                    itemWidth = 60; // حل مشكلة الشاشات الصغيرة جداً
                  }

                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length >= 5 ? 5 : categories.length,
                    itemBuilder: (context, index) {
                      final item = categories[index];

                      return SizedBox(
                        width: itemWidth,
                        child: InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              kGoogleMapRoute,
                              arguments: item.id ?? "",
                            );
                          },
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: const Color(0xFF4594CD),
                                backgroundImage:
                                    (item.iconUrl != null &&
                                        item.iconUrl!.isNotEmpty)
                                    ? NetworkImage(item.iconUrl!)
                                    : null,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.name ??
                                    context.locale.translate("error") ??
                                    'Error',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }

          // === الصف الدائري (أيقونات دائرية) كما هو (ممكن تضيف تمييز لو حابب) ===
          return SizedBox(
            height: 85,
            child: ListView.builder(
              padding: const EdgeInsets.all(0),
              itemCount: categories.length >= 5 ? 5 : categories.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final item = categories[index];
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      kGoogleMapRoute,
                      arguments: item.id ?? "",
                    );
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color(0xFF4594CD),
                        radius: 24,
                        backgroundImage: NetworkImage(
                          item.iconUrl ?? "",
                          scale: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 70,
                        child: Text(
                          item.name ??
                              context.locale.translate("error") ??
                              'Error',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFF666666),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        } else {
          return Text(
            context.locale.translate("error_unknown_state") ??
                'Unknown state ${state.runtimeType}',
          );
        }
      },
    );
  }
}
