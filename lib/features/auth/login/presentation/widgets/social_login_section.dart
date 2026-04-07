import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
// لو هتستخدم SVG لشعارات جوجل/فيسبوك فعّل السطر ده وأضف ملفات الأيقونات في الأصول
// import 'package:flutter_svg/flutter_svg.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({
    super.key,
    required this.onApple,
    required this.onGoogle,
    required this.onFacebook,
    required this.onCreateAccount,
  });

  final VoidCallback onApple;
  final VoidCallback onGoogle;
  final VoidCallback onFacebook;
  final VoidCallback onCreateAccount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ------- العنوان مع الفواصل -------
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
            const SizedBox(width: 8),
            Text(
              context.locale.translate("login_via")!,
              style: TextStyle(
                color: kGreyPreviewTextColor.withOpacity(.5),
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
          ],
        ),
        const SizedBox(height: 16),

        // ------- أزرار السوشيال -------
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialCircleButton(
              onTap: onGoogle,
              child: Image.asset(AssetsData.facebookIcon),
            ),
            _SocialCircleButton(
              onTap: onFacebook,
              child: Image.asset(AssetsData.googleIcon),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Create Account
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              context.locale.translate("dont_have_account") ?? 'ليس لديك حساب؟',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 6),
            GestureDetector(
              onTap: onCreateAccount,
              child: Text(
                context.locale.translate("create_account") ?? 'حساب جديد',
                style: const TextStyle(
                  color: kPrimaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialCircleButton extends StatelessWidget {
  const _SocialCircleButton({required this.onTap, required this.child});

  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkResponse(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        highlightShape: BoxShape.circle,
        child: Container(
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade300),
            color: Colors.white,
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}
