import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/custom_text_field.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>(); // <- إضافة مفتاح

    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                CustomAppBar(
                  appBarTitle: Text(
                    context.locale.translate("forgot_password")!,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  hasArrow: true,
                ),
                const SizedBox(height: 30),
                Text(
                  context.locale.translate("forgot_password_desc") ??
                      'ما تقلقش! بتحصل عادي. اكتب بريدك الإلكتروني وهنبعتلك كود التحقق عليه.',
                  style: const TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.50,
                  ),
                ),
                const SizedBox(height: 30),
                GahezTextField(
                  keyboardType: TextInputType.emailAddress,
                  controller: controller,
                  hint: context.locale.translate("email_label")!,
                  isPassword: false,
                  textInputAction: TextInputAction.done,
                  validator: (value) {
                    final v = (value ?? "").trim();
                    if (v.isEmpty) {
                      return context.locale.translate("please_enter_email") ??
                          'من فضلك أدخل البريد الإلكتروني';
                    }
                    final emailRx = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
                    if (!emailRx.hasMatch(v)) {
                      return context.locale.translate("invalid_email") ??
                          'بريد إلكتروني غير صالح';
                    }
                    return null;
                  },
                  prefix: const Icon(
                    Icons.email_outlined,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 24),
                CustomButton(
                  btnText: context.locale.translate("send") ?? "ارسل",
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      Navigator.pushNamed(
                        context,
                        kVerifyCodeScreenRoute,
                        arguments: controller.text.trim(),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
