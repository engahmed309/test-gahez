import 'package:flutter/material.dart';

import '../../../../../core/utils/assets.dart';
import '../widgets/sign_up_form_widget.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Background Image
          Image.asset(AssetsData.loginBg),

          // Sign Up Form
          Align(alignment: Alignment.bottomCenter, child: SignUpFormWidget()),
        ],
      ),
    );
  }
}
