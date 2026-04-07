import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/network/api/network_api.dart';
import 'package:gahez_egypt/features/home/domain/entity/current_user_entity.dart';
import 'package:gahez_egypt/features/home/presentation/manager/cubit/get_all_providers_cubit.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/utils/constants.dart';
import 'provider_card.dart';
import 'service_card.dart';

class AllProvidersListWidget extends StatelessWidget {
  const AllProvidersListWidget({super.key, this.id});
  final String? id;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllProvidersCubit, GetAllProvidersState>(
      builder: (context, state) {
        return state is GetAllProvidersLoading
            ? Center(
                child: Text(
                  context.locale.translate("loading") ?? "Loading...",
                ),
              )
            : state is GetAllProvidersFailed
            ? Text(state.message)
            : state is GetAllProvidersSuccessful
            ? ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: state.providers.data!.providerData!.length >= 4
                    ? 5
                    : state.providers.data?.providerData?.length ?? 0,
                itemBuilder: (context, index) {
                  return id == state.providers.data!.providerData![index].id
                      ? const SizedBox()
                      : state.providers.data!.providerData![index].id ==
                            Hive.box<CurrentUserEntity>(
                              kCurrentUserBox,
                            ).get(kCurrentUserBox)!.id
                      ? SizedBox()
                      : Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ProviderCard(
                            role:
                                state
                                    .providers
                                    .data!
                                    .providerData?[index]
                                    .businessNames! ??
                                [],

                            name:
                                state
                                    .providers
                                    .data!
                                    .providerData![index]
                                    .userProfileDto
                                    ?.fullName ??
                                context.locale.translate("fail") ??
                                "Fail",
                            imageUrl:
                                Api.baseImageUrl +
                                state
                                    .providers
                                    .data!
                                    .providerData![index]
                                    .userProfileDto!
                                    .avatarUrl!,
                            addressLine1:
                                state
                                    .providers
                                    .data!
                                    .providerData![index]
                                    .businessAddress ??
                                context.locale.translate("fail") ??
                                "Fail",

                            onViewProfile: () {
                              (id != null)
                                  ? Navigator.pushReplacementNamed(
                                      context,
                                      kProviderProfileRoute,

                                      arguments: state
                                          .providers
                                          .data!
                                          .providerData?[index],
                                    )
                                  : Navigator.pushNamed(
                                      context,
                                      kProviderProfileRoute,

                                      arguments: state
                                          .providers
                                          .data!
                                          .providerData?[index],
                                    );

                              /* TODO: فتح الملف */
                            },
                            isFavorite: false,
                            onFavoriteChanged: (fav) {
                              /* TODO: حفظ الحالة */
                            },
                            ratingWidget: ReadonlyRating(
                              rating:
                                  state
                                      .providers
                                      .data!
                                      .providerData?[index]
                                      .averageRating!
                                      .toDouble() ??
                                  0.0,
                            ), // ← ويدجت النجوم بتاعتك
                          ),
                        );
                },
              )
            : Text(
                context.locale.translate("error_unknown_state") ??
                    'error ${state.runtimeType}',
              );
      },
    );
  }
}
