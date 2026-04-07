import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.appBarTitle,
    required this.hasArrow,
    this.onArrowPressed,
  });
  final Widget appBarTitle;
  final bool hasArrow;
  final Function()? onArrowPressed;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: appBarTitle,
      leading: hasArrow
          ? IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.black),
              onPressed: onArrowPressed ?? () => Navigator.pop(context),
            )
          : null,
    );
  }
}
