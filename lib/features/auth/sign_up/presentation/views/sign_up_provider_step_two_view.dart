import 'package:flutter/material.dart';

import '../../../../../core/utils/assets.dart';
import '../widgets/sign_up_provider_step_two_form.dart';

class SignUpProviderStepTwoView extends StatelessWidget {
  const SignUpProviderStepTwoView({super.key});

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
            child: SignUpProviderStepTwoForm(),
          ),
        ],
      ),
    );
  }
}
