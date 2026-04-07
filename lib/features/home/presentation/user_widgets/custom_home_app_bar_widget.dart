import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/network/api/network_api.dart';
import 'package:hive/hive.dart';

import '../../../../core/utils/constants.dart';
import '../../domain/entity/current_user_entity.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomHomeAppBar({super.key, this.title});
  final String? title;
  @override
  Widget build(BuildContext context) {
    CurrentUserEntity? currentUserEntity = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox);

    return AppBar(
      elevation: 0,
      animateColor: false,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      toolbarHeight: 80,
      titleSpacing: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(width: 12),
          // صورة البروفايل
          title != null
              ? Text(
                  title!,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                )
              : CircleAvatar(
                  radius: 24,
                  backgroundColor: kPrimaryColor.withOpacity(.8),

                  backgroundImage: currentUserEntity?.avatarUrl == null
                      ? null
                      : NetworkImage(
                          "${Api.baseImageUrl}${currentUserEntity?.avatarUrl}",
                        ),
                  child: currentUserEntity?.avatarUrl == null
                      ? Icon(Icons.person, color: kGreyTextColor)
                      : null,
                ),
          const SizedBox(width: 12),
          // الاسم و الايميل
          title != null
              ? SizedBox()
              : Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentUserEntity?.fullName ?? "Guest",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.black /* Black-Color */,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        currentUserEntity?.email ?? "Please Sign Up",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xFFAAABAB) /* Grey */,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 1.43,
                        ),
                      ),
                    ],
                  ),
                ),
          const SizedBox(width: 12),
          // أيقونات الإشعارات والرسائل
          Row(
            children: [
              _IconWithBadge(
                icon: AssetsData.bellIcon,
                count: currentUserEntity?.unreadNotificationsCount ?? 0,
                onTap: () {
                  // TODO: افتح صفحة الإشعارات
                },
              ),
              const SizedBox(width: 8),
              _IconWithBadge(
                icon: AssetsData.messageIcon,
                count: currentUserEntity?.unreadMessagesCount ?? 0,
                onTap: () {
                  // TODO: افتح صفحة الرسائل
                },
              ),
              const SizedBox(width: 12),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}

class _IconWithBadge extends StatelessWidget {
  final String icon;
  final int count;
  final VoidCallback onTap;

  const _IconWithBadge({
    required this.icon,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 35,
            height: 35,
            padding: const EdgeInsets.all(8),
            decoration: ShapeDecoration(
              color: const Color(0xFFEEF3F4) /* BG-Color */,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              shadows: [
                BoxShadow(
                  color: Color(0x3F000000),
                  blurRadius: 4,
                  offset: Offset(0, 4),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Image.asset(icon, fit: BoxFit.scaleDown),
          ),
          if (count > 0)
            Positioned(
              top: -2,
              right: -2,
              child: CircleAvatar(
                radius: 9,
                backgroundColor: kPrimaryColor,
                child: Text(
                  "$count",
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
