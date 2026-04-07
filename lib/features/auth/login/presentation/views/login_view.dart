import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/features/auth/login/presentation/widgets/login_form.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../home/domain/entity/current_user_entity.dart';
import '../../../../home/presentation/manager/cubit/current_user_cubit.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          // Background Image
          Image.asset(AssetsData.loginBg),
          // Skip Button
          Positioned(
            top: 60,
            left: 30,
            child: InkWell(
              onTap: () {
                //TO DO
                Navigator.pushReplacementNamed(context, kBottomNavRoute);
              },
              child: Text(
                context.locale.translate("skip")!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Login Form
          Align(
            alignment: Alignment.bottomCenter,
            child: BlocListener<CurrentUserCubit, CurrentUserState>(
              listener: (context, state) async {
                if (state is CurrentUserSuccessful) {
                  //1- SAve data in hive

                  await Hive.box<CurrentUserEntity>(
                    kCurrentUserBox,
                  ).put(kCurrentUserBox, state.user);

                  //2- Navigate
                  Navigator.pushReplacementNamed(context, kBottomNavRoute);
                }
              },
              child: LoginFormWidget(),
            ),
          ),
        ],
      ),
    );
  }
}
