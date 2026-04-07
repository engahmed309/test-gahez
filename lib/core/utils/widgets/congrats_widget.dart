import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import '../../../features/home/presentation/manager/cubit/bottom_nav_cubit.dart';
import '../assets.dart';
import '../constants.dart';
import 'custom_button.dart';

class CongratsWidget extends StatelessWidget {
  const CongratsWidget({super.key, required this.screenRoute});
  final String screenRoute;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 100),

              Image.asset(AssetsData.congrats),
              SizedBox(height: 30),
              Text(
                context.locale.translate("congratulations")!,
                style: TextStyle(
                  color: Colors.black /* Black-Color */,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12),
              Text(
                screenRoute == kChangePasswordRoute
                    ? context.locale.translate("password_changed")!
                    : screenRoute == kLocationPermissionsRoute
                    ? context.locale.translate("account_created")!
                    : screenRoute == kCreateServiceRoute
                    ? context.locale.translate("service_created") ?? ""
                    : screenRoute,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF808080) /* Black-50%-Color */,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.50,
                ),
              ),
              SizedBox(height: 40),
              CustomButton(
                btnText: context.locale.translate("confirm")!,
                onPressed: () {
                  if (screenRoute == kCreateServiceRoute) {
                    // حدّث التبويب للأوامر (index 1) قبل ما تغيّر الروت
                    context.read<BottomNavCubit>().updateBottomNavIndex(1);

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      kBottomNavRoute,
                      (route) => false,
                    );
                  } else {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      kLoginRoute,
                      (route) => false,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
