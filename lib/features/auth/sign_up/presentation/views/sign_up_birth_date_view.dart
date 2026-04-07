import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_app_bar.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';

import '../manager/sign_up_ui/sign_up_ui_cubit.dart';

class SignUpBirthDateView extends StatefulWidget {
  const SignUpBirthDateView({super.key});

  @override
  State<SignUpBirthDateView> createState() => _SignUpBirthDateViewState();
}

class _SignUpBirthDateViewState extends State<SignUpBirthDateView> {
  DateTime? _selected;
  bool _adultChecked = false;

  int get _age {
    if (_selected == null) return 0;
    final now = DateTime.now();
    int years = now.year - _selected!.year;
    final hadBirthdayThisYear =
        (now.month > _selected!.month) ||
        (now.month == _selected!.month && now.day >= _selected!.day);
    if (!hadBirthdayThisYear) years -= 1;
    return years;
  }

  bool get _isAdult => _age >= 18;

  Future<void> _openDatePicker() async {
    final now = DateTime.now();
    final initial = _selected ?? DateTime(now.year - 18, now.month, now.day);
    final minDate = DateTime(now.year - 100, 1, 1);
    final maxDate = now;

    DateTime temp = initial;

    final picked = await showModalBottomSheet<DateTime>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        final screenHeight = MediaQuery.of(ctx).size.height;
        final pickerHeight = screenHeight * 0.30; // 30% من الشاشة بدل 200px

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "اختر التاريخ",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),

                    /// Responsive Picker
                    SizedBox(
                      height: pickerHeight.clamp(
                        150,
                        350,
                      ), // لا يقل عن 150 ولا يزيد عن 350
                      child: CupertinoTheme(
                        data: const CupertinoThemeData(
                          textTheme: CupertinoTextThemeData(
                            dateTimePickerTextStyle: TextStyle(
                              color: Colors.black, // ← لون النص واضح

                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        child: CupertinoDatePicker(
                          mode: CupertinoDatePickerMode.date,
                          initialDateTime: initial,
                          minimumDate: minDate,
                          maximumDate: maxDate,
                          dateOrder: DatePickerDateOrder.dmy,
                          onDateTimeChanged: (d) => temp = d,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// Button (full width)
                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        btnText: context.locale.translate("confirm")!,
                        onPressed: () => Navigator.pop(ctx, temp),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selected = picked;
        _adultChecked = _isAdult;
      });
    }
  }

  String? _two(int? n) => n?.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final t = context.locale;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomAppBar(
                appBarTitle: Text(
                  t.translate("birth_date") ?? "متى وُلدت؟",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                hasArrow: true,
                onArrowPressed: () => Navigator.pop(context),
              ),
              const SizedBox(height: 6),
              const Text(
                'لن يتم جعل هذا عامًا بشكل افتراضي. لكن يجب أن تكون بعمر 18 عامًا أو أكثر للانضمام إلى جاهز.',
                style: TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.50,
                ),
              ),
              const SizedBox(height: 24),

              // ====== الصندوق الموحد مع أيقونة + فواصل منقّطة + (السنة/الشهر/اليوم) ======
              InkWell(
                onTap: _openDatePicker,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: kPrimaryColor, width: 1),
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                  ),
                  // نخلي الـ Row LTR علشان الأيقونة تيجي على الشمال واليوم على اليمين
                  child: Row(
                    textDirection: TextDirection.ltr,
                    children: [
                      const Icon(
                        Icons.calendar_month_outlined,
                        color: Color(0xFF9E9E9E),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      _VDotted(
                        height: 28,
                        color: kPrimaryColor.withOpacity(.35),
                      ),
                      const SizedBox(width: 8),

                      // السنة
                      Expanded(
                        child: _Segment(
                          title: "السنة",
                          value: _selected?.year.toString(),
                        ),
                      ),
                      _VDotted(
                        height: 28,
                        color: kPrimaryColor.withOpacity(.35),
                      ),

                      // الشهر
                      Expanded(
                        child: _Segment(
                          title: "الشهر",
                          value: _two(_selected?.month),
                        ),
                      ),
                      _VDotted(
                        height: 28,
                        color: kPrimaryColor.withOpacity(.35),
                      ),

                      // اليوم (آخر اليمين)
                      Expanded(
                        child: _Segment(
                          title: context.locale.translate("today") ?? "اليوم",
                          value: _two(_selected?.day),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // أنا أكبر من 18 عامًا.
              Row(
                children: [
                  Checkbox(
                    value: _adultChecked,
                    onChanged: (v) =>
                        setState(() => _adultChecked = v ?? false),
                    activeColor: kPrimaryColor,
                    shape: const CircleBorder(),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  Expanded(
                    child: Text(
                      "أنا أكبر من 18 عامًا.",
                      style: TextStyle(
                        color: Colors.black /* Black-Color */,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 1.43,
                      ),
                    ),
                  ),
                ],
              ),
              if (_selected != null && !_isAdult) ...[
                const SizedBox(height: 6),
                const Text(
                  "يجب أن يكون عمرك 18 عامًا أو أكثر.",
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ],
              SizedBox(height: 24),
              // زر تأكيد
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  btnText: t.translate("confirm") ?? "تأكيد",
                  onPressed: (_selected != null && _isAdult && _adultChecked)
                      ? () {
                          context.read<SignUpUiCubit>().setUserBirth(
                            dateOfBirth: _selected!,
                            isOver18Confirmed: _adultChecked,
                          );

                          // TODO: احفظ التاريخ
                          Navigator.pushNamed(
                            context,
                            kChangePasswordRoute,
                            arguments: false,
                          );
                        }
                      : null,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ====== Widgets مساعدة ======

class _VDotted extends StatelessWidget {
  const _VDotted({required this.height, required this.color});
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1,
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          const dash = 3.0;
          const gap = 3.0;
          final count = (constraints.maxHeight / (dash + gap)).floor();
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              count,
              (_) => Container(width: 1, height: dash, color: color),
            ),
          );
        },
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.title, this.value});
  final String title;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final filled = value != null && value!.isNotEmpty;
    return Center(
      child: Text(
        filled ? value! : title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: filled ? Colors.black : const Color(0xFF9E9E9E),
          fontSize: 14,
          fontWeight: filled ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}
