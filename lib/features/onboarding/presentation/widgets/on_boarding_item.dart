import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/gaps.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import '../../../../core/utils/constants.dart';
import '../../data/models/onboarding_model.dart';

class OnBoardingItem extends StatelessWidget {
  const OnBoardingItem({
    super.key,
    required this.pageData,
    required this.controller,
  });
  final OnBoardingModel pageData;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Image.asset(
          pageData.image,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Text(
              context.locale.translate(pageData.title)!,
              textAlign: TextAlign.center,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Gaps.vGap40,
            Text(
              context.locale.translate(pageData.description)!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 165),
          ],
        ),
        Container(
          height: context.screenHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                kPrimaryColor.withOpacity(0),
                kPrimaryColor.withOpacity(0.5),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
