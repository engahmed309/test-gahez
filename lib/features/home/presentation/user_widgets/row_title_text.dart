import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';

class RowTitleText extends StatelessWidget {
  const RowTitleText({super.key, required this.onTap, required this.titleTxt});

  final VoidCallback onTap;
  final String titleTxt;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// النص الرئيسي
        Expanded(
          child: Text(
            titleTxt,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        const SizedBox(width: 8),

        /// زر "عرض الكل"
        TextButton(
          onPressed: onTap,
          child: const Text(
            'عرض الكل',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: kPrimaryColor,
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.43,
            ),
          ),
        ),
      ],
    );
  }
}
