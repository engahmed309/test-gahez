import 'package:flutter/material.dart';

import '../constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.btnText,
    this.color,
    this.txtColor,
    this.txtStyle,
    this.borderColor,
    this.hasIcon = false,
    this.iconWidget,
  });

  final Function()? onPressed;
  final String btnText;
  final Color? color;
  final Color? txtColor;
  final TextStyle? txtStyle;
  final Color? borderColor;
  final bool hasIcon;
  final Widget? iconWidget;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          color: color ?? kPrimaryColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            if (hasIcon) ...[
              iconWidget ??
                  const Icon(Icons.arrow_forward_rounded, color: Colors.white),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                btnText,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    txtStyle ??
                    TextStyle(
                      color: txtColor ?? Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
