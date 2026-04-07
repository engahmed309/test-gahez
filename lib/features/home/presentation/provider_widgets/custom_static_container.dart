import 'package:flutter/material.dart';
import '../../../../core/utils/helper.dart';

class CustomStaticContainer extends StatelessWidget {
  const CustomStaticContainer({
    super.key,
    required this.count,
    required this.title,
    required this.backGroundColor,
  });
  final String count;
  final String title;
  final Color backGroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backGroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            count,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            context.locale.translate("available_orders") ?? 'الطلبات المتاحة',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
