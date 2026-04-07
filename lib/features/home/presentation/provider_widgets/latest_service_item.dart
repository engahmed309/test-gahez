import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../../../core/utils/constants.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/network/api/network_api.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../domain/entity/current_user_entity.dart';

class LatestServiceItem extends StatelessWidget {
  const LatestServiceItem({super.key});

  /// *****  851947cd-ce09-423e-8982-8a7be0897464  ******
  @override
  Widget build(BuildContext context) {
    CurrentUserEntity? currentUserEntity = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E5E5)),
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  "${Api.baseImageUrl}${currentUserEntity!.avatarUrl}",
                  width: 60,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'النظافة',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '20/8/2024',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                        color: const Color(0xFF666666),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.33,
                      ),
                    ),
                    Text(
                      'صيانة وإصلاح أعطال المنزل والمكتب بسرعة وكفاءة ....',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: TextStyle(
                        color: const Color(0xFF666666),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.33,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 35,
                  child: CustomButton(
                    onPressed: () {},
                    btnText: context.locale.translate("agree") ?? "اتفاق",
                    color: kPrimaryColor,
                    txtStyle: TextStyle(
                      color: Colors.white /* White-Color */,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: 35,
                  child: CustomButton(
                    onPressed: () {},
                    btnText: context.locale.translate("details") ?? "تفاصيل",
                    txtStyle: TextStyle(
                      color: const Color(0xFF666666),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    color: Colors.white,
                    borderColor: const Color(0xFF666666),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
