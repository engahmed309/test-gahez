import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';

import '../../../../../core/utils/widgets/custom_text_field.dart';
import '../../../login/presentation/widgets/user_provider_toggler.dart';
import '../manager/sign_up_ui/sign_up_ui_cubit.dart';

class SignUpFormWidget extends StatefulWidget {
  const SignUpFormWidget({super.key});

  @override
  State<SignUpFormWidget> createState() => _SignUpFormWidgetState();
}

class _SignUpFormWidgetState extends State<SignUpFormWidget> {
  bool isCustomer = true; // عميل افتراضيًا

  final _formKey = GlobalKey<FormState>();

  final _usernameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  final _usernameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _usernameFocus
      ..unfocus()
      ..dispose();
    _emailFocus
      ..unfocus()
      ..dispose();
    _phoneFocus
      ..unfocus()
      ..dispose();
    super.dispose();
  }

  void _submit() {
    if ((_formKey.currentState?.validate()) ?? false) {
      final ui = context.read<SignUpUiCubit>();
      final v = ui.state.isUser;
      context.read<SignUpUiCubit>().setUserBasics(
        fullName: _usernameCtrl.text,
        email: _emailCtrl.text,
        phoneNumber: _phoneCtrl.text,
      );

      v
          ? Navigator.pushNamed(context, kSignUpUserStepTwoRoute)
          : Navigator.pushNamed(context, kSignUpProviderStepTwoRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.locale;

    return Container(
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      height: context.screenHeight * .83,
      width: context.screenWidth,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          topRight: Radius.circular(35),
        ),
      ),
      child: FadeInUp(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // عنوان مرحبًا + "في جاهز"
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: t.translate("welcome")!,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: " ${t.translate("in_gahez")}",
                        style: const TextStyle(
                          color: kPrimaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  t.translate("sign_up_desc")!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF808080),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),

                // مبدّل عميل / مقدم خدمة
                UserProviderToggler(
                  isCustomer: isCustomer,
                  onChanged: (value) {
                    BlocProvider.of<SignUpUiCubit>(context).setIsUser(value);

                    setState(() => isCustomer = value);
                  },
                ),
                const SizedBox(height: 30),

                // اسم المستخدم
                GahezTextField(
                  controller: _usernameCtrl,
                  focusNode: _usernameFocus,
                  hint: t.translate("username_label")!,
                  prefix: const Icon(
                    Icons.person,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_emailFocus),
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) return t.translate("err_username_required") ?? "من فضلك أدخل اسم المستخدم";
                    if (v.length < 3) return t.translate("err_username_min") ?? "اسم المستخدم لا يقل عن 3 أحرف";
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                // البريد الإلكتروني
                GahezTextField(
                  controller: _emailCtrl,
                  focusNode: _emailFocus,
                  hint: t.translate("email_label")!,
                  prefix: const Icon(
                    Icons.email_outlined,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_phoneFocus),
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) return t.translate("error_email_required") ?? "من فضلك أدخل البريد الإلكتروني";
                    final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v);
                    if (!ok) return t.translate("error_email_invalid") ?? "بريد إلكتروني غير صالح";
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                // رقم الهاتف
                GahezTextField(
                  controller: _phoneCtrl,
                  focusNode: _phoneFocus,
                  hint: t.translate("phone_number")!,
                  prefix: const Icon(
                    Icons.phone_iphone,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,

                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) return t.translate("err_phone_required") ?? "من فضلك أدخل رقم الهاتف";
                    // تحقق بسيط لرقم مصري: يبدأ بـ 010/011/012/015 + 8 أرقام
                    final eg = RegExp(r'^01[0-2,5][0-9]{8}$');
                    if (!eg.hasMatch(v)) return t.translate("err_phone_invalid") ?? "رقم هاتف غير صالح";
                    return null;
                  },
                  onFieldSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 24),

                // زر استمرار
                CustomButton(
                  onPressed: _submit,
                  btnText: t.translate("continue")!,
                ),
                const SizedBox(height: 50),

                // لديك حساب بالفعل؟ تسجيل الدخول
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      t.translate("already_have_account")!,
                      style: TextStyle(
                        color: Colors.black /* Black-Color */,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, kLoginRoute);
                      },
                      child: Text(
                        t.translate("login_title")!,
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
