import 'package:flutter/material.dart';

import '../../../../../core/utils/assets.dart';
import '../widgets/sign_up_user_Step_two_form.dart';

class SignUpUserStepTwoView extends StatelessWidget {
  const SignUpUserStepTwoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Background Image
          Image.asset(AssetsData.loginBg),

          // Sign Up Form
          Align(
            alignment: Alignment.bottomCenter,
            child: SignUpUserStepTwoForm(),
          ),
        ],
      ),
    );
  }
}
