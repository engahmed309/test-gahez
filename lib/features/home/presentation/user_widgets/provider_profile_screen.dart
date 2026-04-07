import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/features/home/presentation/user_widgets/row_title_text.dart';

import '../../../../core/utils/network/api/network_api.dart';
import '../../data/models/get_all_providers_model/datum.dart';
import '../manager/cubit/get_all_providers_cubit.dart';
import 'all_providers_list_widget.dart';
import 'service_card.dart';

class ProviderProfileScreen extends StatelessWidget {
  const ProviderProfileScreen({super.key, required this.provider});
  final ProviderData provider;
  @override
  Widget build(BuildContext context) {
    if (context.mounted) {
      context.read<GetAllProvidersCubit>().getAllProviders(
        serviceCategoryId: provider.serviceCategories![0].id,
      );
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                height: 400,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: kPrimaryColor,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                    BoxShadow(
                      color: Colors.white,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Image.network(
                  "${Api.baseImageUrl}${provider.userProfileDto!.avatarUrl!}",
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20,
                      left: context.locale.isEnLocale ? 0 : 20,
                      right: context.locale.isEnLocale ? 20 : 0,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  SizedBox(height: 80),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                provider.userProfileDto!.fullName!,

                                softWrap: true,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (provider.serviceCategories!.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  provider.serviceCategories!
                                      .map((e) => e.name)
                                      .join(', '),

                                  softWrap: true,
                                  maxLines: 2, // يلف حتى 3 سطور
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 50,
                          height: 50,
                          decoration: ShapeDecoration(
                            color: const Color(0xCCEBF3FA),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Icon(
                            Icons.mail_outline_rounded,
                            color: kPrimaryColor,
                          ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 50,
                          height: 50,
                          decoration: ShapeDecoration(
                            color: const Color(0xCCEBF3FA),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Icon(
                            Icons.add_ic_call_outlined,
                            color: kPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                margin: const EdgeInsets.only(top: 240),
                alignment: Alignment.topCenter,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 20,
                ),
                width: context.screenWidth,
                height: 150,
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: ShapeDecoration(
                              color: Color(0xff589FD2),
                              shape: OvalBorder(),
                            ),
                            child: Icon(
                              Icons.people_outline_rounded,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 10),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '1000+',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                Text(
                                  'خدمه',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: ShapeDecoration(
                              color: Color(0xff589FD2),
                              shape: OvalBorder(),
                            ),
                            child: Icon(
                              Icons.military_tech_rounded,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 10),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${provider.yearsOfExperience!} سنوات",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                Text(
                                  'خبرة',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 340),
                width: context.screenWidth,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'السيرة الذاتية',

                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.businessDescription!,
                      style: TextStyle(
                        color: const Color(0xFF666666),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.33,
                      ),
                    ),

                    SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.call_outlined, color: kPrimaryColor),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  provider.userProfileDto?.phoneNumber ?? '',
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    height: 1.33,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 12),

                        // الإيميل - ياخد نص العرض التاني
                        Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.mail_outline_rounded,
                                color: kPrimaryColor,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  provider.userProfileDto?.email ?? '',
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    height: 1.33,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    //Test Api
                    Text(
                      'الموقع',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined, color: kPrimaryColor),
                        Text(
                          provider.businessAddress ?? '',
                          style: TextStyle(
                            color: const Color(0xFF666666),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.33,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    InkWell(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          kGoogleMapRoute,
                          arguments: provider.serviceCategories![0].id,
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "https://maps.googleapis.com/maps/api/staticmap?center=${provider.userProfileDto?.lat},${provider.userProfileDto?.lng}&zoom=17&size=600x300&markers=color:red%7C${provider.userProfileDto?.lat},${provider.userProfileDto?.lng}&key=AIzaSyAcfy7S_h_8E06Sfq7bIKg0v3M9hZz_mKA",
                          width: context.screenWidth,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    RowTitleText(onTap: () {}, titleTxt: "خدماتي"),
                    SizedBox(
                      height: 240,
                      child: ListView.builder(
                        itemCount: provider.serviceCategories!.length,
                        scrollDirection: Axis.horizontal,

                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(
                              right: context.locale.isEnLocale ? 12 : 0,
                              left: context.locale.isEnLocale ? 0 : 12,
                            ),
                            child: SizedBox(
                              width: 150,
                              //  height: 250,
                              child: ServiceCard(
                                imageUrl:
                                    provider.serviceCategories![index].iconUrl!,
                                title: provider.serviceCategories![index].name!,
                                description: provider
                                    .serviceCategories![index]
                                    .description!,
                                //     rating: 4.0, // قادم من الباك اند
                                onOrder: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    kGoogleMapRoute,
                                    arguments:
                                        provider.serviceCategories![index].id,
                                  );
                                },
                                onFavoriteChanged: (isFav) {},
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    RowTitleText(
                      onTap: () {},
                      titleTxt: context.locale.translate('service_providers')!,
                    ),
                    AllProvidersListWidget(id: provider.id!),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
