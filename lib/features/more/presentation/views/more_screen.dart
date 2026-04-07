import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/assets.dart';
import '../../../../core/utils/constants.dart';
import '../../../home/domain/entity/current_user_entity.dart';
import '../widgets/custom_more_item.dart';
import '../widgets/lang_dialog.dart';
import '../widgets/profile_image_widget.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  static const _notifPrefKey = 'notif_enabled';
  bool notificationsEnabled = false; // 👈 افتراضي بسيط من غير لودينج

  @override
  void initState() {
    super.initState();
    _loadNotif(); // هنحدّث الـ state لما القيمة تيجي، بدون Placeholder
  }

  Future<void> _loadNotif() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool(_notifPrefKey);
    if (!mounted) return;
    setState(() => notificationsEnabled = saved ?? false);
  }

  Future<void> _setNotif(bool v) async {
    setState(() => notificationsEnabled = v);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_notifPrefKey, v);
  }

  @override
  Widget build(BuildContext context) {
    CurrentUserEntity? currentUserEntity = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox);

    return FadeInUp(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ListView(
            children: [
              const SizedBox(height: 10),
              Text(
                currentUserEntity?.fullName ?? "Guest",
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                currentUserEntity?.email ?? "Please Sign Up",
                style: const TextStyle(
                  color: Color(0xFF999999),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.43,
                ),
              ),
              const SizedBox(height: 5),

              const ProfileImageWidget(),

              Text(
                context.locale.translate("header_account") ?? "Fail 1",
                textAlign: TextAlign.start,
                style: const TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xCCEBF3FA),
                ),
                child: Column(
                  children: [
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.editPen,
                      title:
                          context.locale.translate("item_edit_account") ??
                          "Fail 2",
                    ),
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.passwordLock,
                      title:
                          context.locale.translate("item_change_password") ??
                          "Fail 3",
                    ),
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.locationMore,
                      title:
                          context.locale.translate("item_address") ?? "Fail 4",
                    ),
                    CustomMoreItem(
                      onTap: () async {
                        await LanguageSelectorDialog.show(context);
                      },
                      iconPath: AssetsData.language,
                      title:
                          context.locale.translate("item_language") ??
                          "Fail 5 ",
                    ),
                    CustomMoreItem(
                      iconPath: AssetsData.bellIcon,
                      title:
                          context.locale.translate("item_notifications") ??
                          "Fail 6",
                      isToggle: true,
                      switchValue: notificationsEnabled,
                      onToggle: _setNotif,
                      toggleOnTileTap: true,
                      // switchScale: 0.82 // لو حابب تغيّرها
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),
              Text(
                context.locale.translate("header_help_support") ??
                    'المساعدة والدعم',
                textAlign: TextAlign.start,
                style: const TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color(0xCCEBF3FA),
                ),
                child: Column(
                  children: [
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.conditions,
                      title: context.locale.translate("item_terms") ?? "Fail 7",
                    ),
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.privacy,
                      title:
                          context.locale.translate("item_privacy") ?? "Fail 8",
                    ),
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.whoAreWe,
                      title: context.locale.translate("item_about") ?? "Fail 9",
                    ),
                    CustomMoreItem(
                      onTap: () {},
                      iconPath: AssetsData.contactUs,
                      title:
                          context.locale.translate("item_contact") ?? "Fail 10",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),
              CustomMoreItem(
                title: context.locale.translate("button_logout") ?? "Fail 11",
                iconPath: AssetsData.logout,
                onTap: () {
                  Hive.box(kAccessTokenBox).clear();
                  Hive.box<CurrentUserEntity>(kCurrentUserBox).clear();
                  Navigator.pushReplacementNamed(context, kLoginRoute);
                },
                isLogout: true,
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
