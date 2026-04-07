import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';
import 'package:gahez_egypt/features/auth/login/presentation/manager/cubit/sign_in_cubit.dart';
import 'package:hive/hive.dart';

import '../../../../../core/utils/widgets/custom_text_field.dart';
import '../../../../home/presentation/manager/cubit/current_user_cubit.dart';
import 'social_login_section.dart';
import 'user_provider_toggler.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  bool isCustomer = true; // default: عميل
  bool rememberMe = false;

  final loginFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _emailFocus
      ..unfocus()
      ..dispose();
    _passwordFocus
      ..unfocus()
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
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
      child: FadeInDown(
        child: Form(
          key: loginFormKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: SingleChildScrollView(
            child: Column(
              //  crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: context.locale.translate("log") ?? "fail",
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text: " ${context.locale.translate("in")!}",
                        style: const TextStyle(
                          color: kPrimaryColor,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  context.locale.translate("login_desc")!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF808080),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),

                // User and provider toggler
                UserProviderToggler(
                  isCustomer: isCustomer,
                  onChanged: (value) {
                    setState(() {
                      isCustomer = value;
                    });
                    //Test login
                    isCustomer
                        ? BlocProvider.of<SignInCubit>(context).signIn(
                            identifier: "enga.abdelwahed@gmail.com",
                            password: "Aa111111",
                          )
                        : //Test login  provider
                          BlocProvider.of<SignInCubit>(context).signIn(
                            identifier: "enga.abdelwaher@gmail.com",
                            password: "Aa111111",
                          );
                  },
                ),
                const SizedBox(height: 30),

                // Email
                GahezTextField(
                  controller: emailController,
                  focusNode: _emailFocus,
                  hint: context.locale.translate("email_label")!,
                  prefix: const Icon(
                    Icons.email_outlined,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_passwordFocus),
                  validator: (value) {
                    final v = value?.trim() ?? '';
                    if (v.isEmpty) {
                      return context.locale.translate("error_email_required")!;
                    }
                    final ok = RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v);
                    if (!ok) {
                      return context.locale.translate("error_email_invalid")!;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),

                // Password
                GahezTextField(
                  controller: passwordController,
                  focusNode: _passwordFocus,
                  hint: context.locale.translate("password_label")!,
                  prefix: const Icon(
                    Icons.lock,
                    color: kPrimaryColor,
                    size: 20,
                  ),
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  //   onFieldSubmitted: (_) => _submit(),
                  validator: (value) {
                    final v = value ?? '';
                    if (v.trim().isEmpty) {
                      return context.locale.translate(
                        "error_password_required",
                      )!;
                    }
                    if (v.length < 8) return 'كلمة المرور لا تقل عن 8 أحرف';
                    return null;
                  },
                ),

                // Remember me + forgot password
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Checkbox(
                            value: rememberMe,
                            onChanged: (v) =>
                                setState(() => rememberMe = v ?? false),
                            activeColor: kPrimaryColor,
                            checkColor: Colors.white,
                            side: const BorderSide(
                              color: Color(0xFFBDBDBD),
                              width: 1.4,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              context.locale.translate("remember_me") ??
                                  'تذكّرني',
                              style: const TextStyle(
                                color: kGreyTextColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, kForgetPasswordRoute);
                      },
                      child: Text(
                        context.locale.translate("forgot_password")!,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: kGreyTextColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Login button
                BlocConsumer<SignInCubit, SignInState>(
                  listener: (context, state) async {
                    if (state is SigInSuccessful) {
                      Hive.box(
                        kAccessTokenBox,
                      ).put(kAccessTokenBox, state.user.data!.accessToken!);
                      if (!mounted) return; // حماية

                      await BlocProvider.of<CurrentUserCubit>(
                        context,
                      ).getCurrentUser();
                    } else {
                      if (state is SigInFailed) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              state.message == "400"
                                  ? "يرجى التحقق من البريد الالكتروني وكلمة المرور"
                                  : state.message,
                            ),
                          ),
                        );
                      }
                    }
                  },
                  builder: (context, state) {
                    return state is SigInLoading
                        ? const CircularProgressIndicator(color: kPrimaryColor)
                        : CustomButton(
                            onPressed: () async {
                              // BlocProvider.of<SignInCubit>(context).signIn(
                              //   identifier: "enga.abdelwahed@gmail.com",
                              //   password: "a123456789",
                              // );
                              if (loginFormKey.currentState!.validate()) {
                                BlocProvider.of<SignInCubit>(context).signIn(
                                  identifier: emailController.text,
                                  password: passwordController.text,
                                );
                              }
                            },
                            btnText: context.locale.translate("login_button")!,
                          );
                  },
                ),
                const SizedBox(height: 20),

                SocialLoginSection(
                  onApple: () {},
                  onGoogle: () {},
                  onFacebook: () {},
                  onCreateAccount: () {
                    Navigator.pushReplacementNamed(context, kSignUpRoute);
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
