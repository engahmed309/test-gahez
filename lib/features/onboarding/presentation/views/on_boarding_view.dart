import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../data/data_source/on_boarding_local_data_source.dart';
import '../widgets/on_boarding_item.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final PageController pageController = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // pageView of onBoarding
          PageView.builder(
            controller: pageController,
            itemCount: onBoardingList.length,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            itemBuilder: (context, index) {
              return OnBoardingItem(
                pageData: onBoardingList[index],
                controller: pageController,
              );
            },
          ),
          //Shadow

          //Skip Button
          Positioned(
            bottom: 40,
            right: context.locale.isEnLocale ? null : 24,
            left: context.locale.isEnLocale ? 24 : null,
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, kLoginRoute);

                //      pageController.jumpToPage(onBoardingList.length - 1);
              },
              child: Text(
                context.locale.translate("skip")!,
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
          //Next Button
          Positioned(
            bottom: 40,
            right: !context.locale.isEnLocale ? null : 24,
            left: !context.locale.isEnLocale ? 24 : null,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: Size(44, 40),
                backgroundColor: kPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              onPressed: () {
                if (currentIndex == onBoardingList.length - 1) {
                  Navigator.pushReplacementNamed(context, kLoginRoute);
                } else {
                  pageController.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.ease,
                  );
                }
              },
              child: Icon(Icons.arrow_forward_rounded, color: Colors.white),
            ),
          ),
          // Indicator
          Positioned(
            bottom: 120,
            child: SmoothPageIndicator(
              controller: pageController,
              count: onBoardingList.length,
              effect: const ExpandingDotsEffect(
                dotHeight: 3,
                dotWidth: 10,
                activeDotColor: Colors.white,
                expansionFactor: 5,
                dotColor: Colors.white,
                spacing: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
