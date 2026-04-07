import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_app_bar.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';

class VerifyCodeView extends StatefulWidget {
  const VerifyCodeView({super.key, required this.email});
  final String email;

  @override
  State<VerifyCodeView> createState() => _VerifyCodeViewState();
}

class _VerifyCodeViewState extends State<VerifyCodeView> {
  String _code = "";
  bool _otpComplete = false;

  Timer? _timer;
  int _seconds = 60;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return; // حارس مهم
      if (_seconds == 0) {
        t.cancel();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  Future<void> _resendCode() async {
    // TODO: نادِ API لإرسال الكود من جديد
    _startTimer();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.locale.translate("otp_resent") ?? "تم إرسال الرمز مجددًا",
        ),
      ),
    );
  }

  void _confirm() async {
    // TODO: فعّل التحقق من الكود هنا عبر API
    // مثال: await AuthApi.verifyOtp(email: widget.email, code: _code);
    // Note: _code is used in onChanged and onCompleted callbacks
    if (_code.length == 6) {
      widget.email.startsWith("signup")
          ? Navigator.pushReplacementNamed(context, kAcceptTermsRoute)
          : Navigator.pushReplacementNamed(
              context,
              kChangePasswordRoute,
              arguments: true,
            );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.locale;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // AppBar
              CustomAppBar(
                hasArrow: true,
                onArrowPressed: () {
                  Navigator.pop(context);
                },
                appBarTitle: Text(
                  t.translate("code")!,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 8),
              Image.asset(AssetsData.otp, width: 250, height: 170),

              const SizedBox(height: 24),

              // الوصف + الإيميل الملون
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: t.translate("check_your_email")!,
                      style: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.50,
                      ),
                    ),
                    TextSpan(
                      text: context.read<SignUpUiCubit>().state.email,
                      style: const TextStyle(
                        color: kPrimaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // OTP Fields
              Directionality(
                textDirection: TextDirection.ltr, // الأرقام من الشمال لليمين
                child: PinCodeTextField(
                  appContext: context,
                  length: 6, // ✅ OTP مكوّن من 6 أرقام
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  autoDismissKeyboard: true,
                  cursorColor: kPrimaryColor,
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(25), // دوائر زي التصميم
                    fieldHeight: 60,
                    fieldWidth: 45,
                    activeColor: kPrimaryColor,
                    selectedColor: kPrimaryColor,
                    inactiveColor: kPrimaryColor.withOpacity(.4),
                    activeFillColor: Colors.white,
                    selectedFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    borderWidth: 1.2,
                  ),
                  enableActiveFill: true,
                  onChanged: (v) {
                    if (v.length <= 6) {
                      // ✅ حماية
                      setState(() {
                        _code = v;
                        _otpComplete = v.length == 6;
                      });
                    }
                  },
                  onCompleted: (v) {
                    setState(() {
                      _code = v;
                      _otpComplete = true;
                    });
                  },
                ),
              ),

              const SizedBox(height: 8),

              // المؤقت + إعادة الإرسال
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _seconds == 0 ? _resendCode : null,
                    child: Text(
                      t.translate("resend_code")!,
                      style: TextStyle(
                        color: _seconds == 0
                            ? kPrimaryColor
                            : kPrimaryColor.withOpacity(.5),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    _seconds > 0
                        ? "00:${_seconds.toString().padLeft(2, '0')}"
                        : "00:00",
                    style: TextStyle(
                      color: Colors.black.withValues(alpha: 0.80) /* Color */,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 2.50,
                      letterSpacing: 0.70,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // زر التأكيد
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  btnText: t.translate("confirm") ?? "تأكيد",
                  onPressed: _otpComplete ? _confirm : null,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
