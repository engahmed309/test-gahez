import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';

import '../../../../../core/utils/assets.dart';
import '../../../../chat/presentation/managers/create_conversation/create_conversation_cubit.dart';
import '../../data/models/user_orders_model/datum.dart';

class OrderCardItem extends StatelessWidget {
  const OrderCardItem({
    super.key,
    this.isDone,
    this.isCancelled,
    required this.order,
  });
  final bool? isDone;
  final bool? isCancelled;
  final UserOrdersDatum? order;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffF3F2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          CustomOrderTextRow(
            serviceName: "${context.locale.translate("service") ?? "الخدمة"} :",
            providerName: order?.title ?? "",
            hasDetailsButton: true,
          ),
          SizedBox(height: 10),
          CustomOrderTextRow(
            serviceName:
                "${context.locale.translate("service_provider_label") ?? "مقدم الخدمة"} :",
            providerName: order?.providerData == null
                ? context.locale.translate("provider_not_selected") ??
                    "لم يتم تحديد مقدم الخدمة"
                : order?.providerData?["personalData"]["fullName"] ?? "",
            hasDetailsButton: false,
          ),
          SizedBox(height: 10),
          CustomOrderTextRow(
            serviceName:
                "${context.locale.translate("phone_number_label") ?? "رقمة"} :",
            providerName: order?.providerData == null
                ? context.locale.translate("provider_phone_not_selected") ??
                    "لم يتم تحديد  رقم مقدم الخدمة"
                : order?.providerData?["personalData"]["phoneNumber"] ?? "",
            hasDetailsButton: false,
          ),
          SizedBox(height: 10),
          CustomOrderTextRow(
            serviceName:
                "${context.locale.translate("address_label") ?? "عنوانة"} :",
            providerName: order?.providerData == null
                ? context.locale.translate("provider_not_selected") ??
                    "لم يتم تحديد مقدم الخدمة"
                : order?.providerData?["personalData"]["address"] ??
                    context.locale.translate("address_not_determined") ??
                    "غير محدد",
            hasDetailsButton: false,
          ),
          SizedBox(height: 10),
          (isDone != null || isCancelled != null)
              ? SizedBox(
                  height: 35,
                  child: CustomButton(
                    onPressed: () {},
                    color: isDone == true
                        ? Color(0xffB8E0B9)
                        : isCancelled == true
                        ? Color(0xffF1A7A7)
                        : Color(0xffF3F2F2),
                    btnText: context.locale.translate("order_completed") ??
                        "طلب منتهي",
                    txtStyle: TextStyle(
                      color: const Color(0xFF666666),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: context.screenWidth * .35,
                      height: 35,
                      child: CustomButton(
                        onPressed: () {},
                        btnText:
                            context.locale.translate("cancel_order") ?? "الغاء",
                        txtStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        hasIcon: true,
                        iconWidget: Image.asset(AssetsData.cancelIcon),
                      ),
                    ),
                    SizedBox(width: 20),
                    SizedBox(
                      width: context.screenWidth * .35,
                      height: 35,
                      child: CustomButton(
                        color: Color(0xffF3F2F2),
                        borderColor: Colors.black,
                        onPressed: () {
                          (order?.providerId != null &&
                                  order?.providerId !=
                                      "00000000-0000-0000-0000-000000000000")
                              ? BlocProvider.of<CreateConversationCubit>(
                                  context,
                                ).createConversation(
                                  providerId:
                                      order
                                          ?.providerData?["personalData"]["id"] ??
                                      "",
                                  userId: order?.userId ?? "",
                                )
                              : context.showSnackBar(
                                  context.locale.translate(
                                        "provider_not_selected",
                                      ) ??
                                      "لم يتم تحديد مقدم الخدمة",
                                );
                        },
                        btnText: context.locale.translate("agree") ?? "اتفاق",
                        txtStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        txtColor: Colors.black,
                        hasIcon: true,
                        iconWidget: Image.asset(AssetsData.dealIcon),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class CustomOrderTextRow extends StatelessWidget {
  const CustomOrderTextRow({
    super.key,
    required this.serviceName,
    required this.providerName,
    required this.hasDetailsButton,
  });
  final String serviceName;
  final String providerName;
  final bool hasDetailsButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          serviceName,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
            color: const Color(0xFF4594CD),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        Flexible(
          fit: FlexFit.tight,
          child: Text(
            providerName,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: TextStyle(
              color: const Color(0xFF666666),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        hasDetailsButton
            ? Text(
                context.locale.translate("details") ?? 'تفاصيل',
                style: TextStyle(
                  color: const Color(0xFF4594CD),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              )
            : const SizedBox(),
      ],
    );
  }
}
