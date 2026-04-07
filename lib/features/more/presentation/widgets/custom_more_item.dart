import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

class CustomMoreItem extends StatelessWidget {
  const CustomMoreItem({
    super.key,
    required this.title,
    required this.iconPath,
    this.onTap,
    this.isToggle = false,
    this.isLogout = false,
    this.switchValue,
    this.onToggle,
    this.toggleOnTileTap = true,
    this.switchScale = 0.82, // 👈 تصغير السويتش
  }) : assert(
         isToggle == false || (switchValue != null && onToggle != null),
         'When isToggle is true you must provide switchValue and onToggle.',
       );

  final String title;
  final String iconPath;
  final VoidCallback? onTap;
  final bool isToggle;
  final bool isLogout;
  final bool? switchValue;
  final ValueChanged<bool>? onToggle;
  final bool toggleOnTileTap;
  final double switchScale;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: isLogout ? const Color(0xFFFBE9E9) : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Image.asset(
        iconPath,
        height: 20,
        width: 20,
        fit: BoxFit.scaleDown,
      ),

      onTap: isToggle && toggleOnTileTap
          ? () => onToggle?.call(!(switchValue!))
          : onTap,

      title: Text(
        title,
        style: TextStyle(
          color: isLogout ? const Color(0xFFDC2626) : Colors.black,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),

      trailing: isLogout
          ? const SizedBox()
          : isToggle
          ? Transform.scale(
              scale: switchScale,
              alignment: context.locale.isEnLocale
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Switch(
                value: switchValue!,
                onChanged: onToggle,
                activeThumbColor: kPrimaryColor,
                thumbColor: WidgetStateProperty.all(Colors.white),
              ),
            )
          : const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
              color: Colors.black,
            ),
    );
  }
}
