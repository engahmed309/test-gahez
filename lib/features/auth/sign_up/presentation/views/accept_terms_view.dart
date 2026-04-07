import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_app_bar.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';

class AcceptTermsView extends StatelessWidget {
  const AcceptTermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            CustomAppBar(
              appBarTitle: Text(
                context.locale.translate("terms_of_service")!,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              hasArrow: true,
            ),
            const SizedBox(height: 16),

            Expanded(
              child: ListView(
                shrinkWrap: true,

                //   crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.locale.translate("terms_and_conditions")!,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'لوريم إيبسوم هو ببساطة نص شكلي يستخدم في صناعة الطباعة والتنضيد. كان لوريم إيبسوم النص الشكلي القياسي في هذه الصناعة منذ القرن السادس عشر، عندما قام طابع غير معروف بأخذ مجموعة من الأحرف وخلطها ليصنع كتاب نماذج. لقد صمد هذا النص ليس فقط لخمسة قرون، بل قفز أيضًا إلى التنضيد الإلكتروني، دون أن يتغير بشكل جوهري. وقد أصبح شائعًا في الستينيات مع إصدار أوراق ليتراسيت التي تحتوي على مقاطع من لوريم إيبسوم، ومؤخرًا مع برامج النشر المكتبي مثل ألدوس بيج ميكر التي تحتوي على نسخ من لوريم إيبسوم.',
                    style: TextStyle(
                      color: const Color(0xFF8C95A3),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    context.locale.translate("privacy_policy")!,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'لوريم إيبسوم هو ببساطة نص شكلي يستخدم في صناعة الطباعة والتنضيد. كان لوريم إيبسوم النص الشكلي القياسي في هذه الصناعة منذ القرن السادس عشر، عندما قام طابع غير معروف بأخذ مجموعة من الأحرف وخلطها ليصنع كتاب نماذج. لقد صمد هذا النص ليس فقط لخمسة قرون، بل قفز أيضًا إلى التنضيد الإلكتروني، دون أن يتغير بشكل جوهري. وقد أصبح شائعًا في الستينيات مع إصدار أوراق ليتراسيت التي تحتوي على مقاطع من لوريم إيبسوم، ومؤخرًا مع برامج النشر المكتبي مثل ألدوس بيج ميكر التي تحتوي على نسخ من لوريم إيبسوم.',
                    style: TextStyle(
                      color: const Color(0xFF8C95A3),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      onPressed: () {},
                      btnText: context.locale.translate("reject") ?? "رفض",
                      txtColor: Color(0xFF808080),

                      color: Color(0xFFF0EFEF),
                    ),
                  ),
                  SizedBox(width: 24),
                  Expanded(
                    child: CustomButton(
                      onPressed: () {
                        Navigator.pushNamed(context, kLocationPermissionsRoute);
                      },

                      btnText: context.locale.translate("accept") ?? "قبول",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
