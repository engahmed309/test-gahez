import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_app_bar.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/custom_text_field.dart';
import '../../../sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key, required this.isForgetPassword});
  final bool isForgetPassword;

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: نداء API لتغيير كلمة المرور
      // مثال: await AuthApi.changePassword(_passwordController.text.trim());

      context.read<SignUpUiCubit>().setUserPassword(
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
      );

      // Remove all screens and go to login screen
      widget.isForgetPassword
          ? Navigator.pushReplacementNamed(
              context,
              kCongratsRoute,
              arguments: kChangePasswordRoute,
            )
          : Navigator.pushNamed(
              context,
              kVerifyCodeScreenRoute,
              arguments: "signup_email",
            );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Form(
            // ✅ لازم الفورم هنا
            key: _formKey,
            child: Column(
              children: [
                CustomAppBar(
                  appBarTitle: Text(
                    widget.isForgetPassword
                        ? context.locale.translate("reset_password")!
                        : context.locale.translate("set_password")!,
                  ),
                  hasArrow: true,
                ),
                const SizedBox(height: 20),
                !widget.isForgetPassword
                    ? Text(
                        context.locale.translate("set_password_desc")!,
                        style: TextStyle(
                          color: const Color(0xFF777777) /* grey */,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          height: 1.50,
                        ),
                      )
                    : SizedBox(),
                SizedBox(height: widget.isForgetPassword ? 0 : 20),

                // كلمة المرور الجديدة
                GahezTextField(
                  controller: _passwordController,
                  focusNode: _passwordFocus,
                  hint: context.locale.translate("password_label")!,
                  prefix: const Icon(
                    Icons.lock,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  isPassword: true,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => _confirmPasswordFocus.requestFocus(),
                  validator: (value) {
                    final v = (value ?? '').trim();

                    if (v.isEmpty) {
                      return context.locale.translate(
                        "error_password_required",
                      )!;
                    }
                    if (v.length < 8) {
                      return 'كلمة المرور لا تقل عن 8 أحرف';
                    }
                    if (!RegExp(r'[A-Z]').hasMatch(v)) {
                      return 'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل';
                    }
                    if (!RegExp(r'[a-z]').hasMatch(v)) {
                      return 'يجب أن تحتوي كلمة المرور على حرف صغير واحد على الأقل';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 6),
                Text(
                  context.locale.translate("reset_password_desc")!,
                  style: const TextStyle(
                    color: Color(0xFF808080),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.33,
                    letterSpacing: 0.60,
                  ),
                ),
                const SizedBox(height: 12),

                // تأكيد كلمة المرور
                GahezTextField(
                  controller: _confirmPasswordController,
                  focusNode: _confirmPasswordFocus,
                  hint:
                      context.locale.translate("confirm_password_label") ??
                      context.locale.translate("password_label")!,
                  prefix: const Icon(
                    Icons.lock,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) {
                      return context.locale.translate(
                        "error_password_required",
                      )!;
                    }
                    if (v.length < 8) return 'كلمة المرور لا تقل عن 8 أحرف';
                    if (v != _passwordController.text.trim()) {
                      return 'كلمتا المرور غير متطابقتين';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    btnText: context.locale.translate("confirm")!,
                    onPressed: _submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
