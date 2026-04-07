// lib/features/auth/sign_up/ui/sign_up_user_step_two_form.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/helper.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/custom_text_field.dart';
import '../manager/sign_up_ui/sign_up_ui_cubit.dart';
import 'upload_card.dart';

enum SelectedGender { male, female }

class SignUpUserStepTwoForm extends StatefulWidget {
  const SignUpUserStepTwoForm({super.key});

  @override
  State<SignUpUserStepTwoForm> createState() => _SignUpUserStepTwoFormState();
}

class _SignUpUserStepTwoFormState extends State<SignUpUserStepTwoForm> {
  final _formKey = GlobalKey<FormState>();

  // toggler (عميل/مقدم خدمة) - UI فقط
  bool isCustomer = true;

  // الرقم القومي
  final _nidCtrl = TextEditingController();
  final _nidFocus = FocusNode();

  // النوع
  SelectedGender selectedGender = SelectedGender.male;

  @override
  void dispose() {
    _nidCtrl.dispose();
    _nidFocus
      ..unfocus()
      ..dispose();
    super.dispose();
  }

  // نفس شيت اختيار المصدر، وبعدها ننده الكيوبت
  Future<void> _chooseAndPick(ImageSlot slot) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PickTile(
                icon: Icons.photo_camera_outlined,
                label:
                    context.locale.translate("pick_source_camera") ??
                    "الكاميرا",
                source: ImageSource.camera,
              ),
              _PickTile(
                icon: Icons.photo_library_outlined,
                label:
                    context.locale.translate("pick_source_gallery") ?? "المعرض",
                source: ImageSource.gallery,
              ),
            ],
          ),
        );
      },
    );
    if (source == null) return;
    await context.read<SignUpUiCubit>().pickImage(slot, source);
  }

  void _submit() {
    final okForm = _formKey.currentState?.validate() ?? false;
    if (!okForm) return;

    final ui = context.read<SignUpUiCubit>();
    final avatar = ui.fileOf(ImageSlot.profile); // 👈 موحد مع نفس الكيوبت
    final idFront = ui.fileOf(ImageSlot.idFront);
    final idBack = ui.fileOf(ImageSlot.idBack);

    if (avatar == null || idFront == null || idBack == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.locale.translate("please_upload_all_images") ??
                "من فضلك ارفع كل الصور المطلوبة",
          ),
        ),
      );
      return;
    }
    context.read<SignUpUiCubit>().setUserIdentity(
      nationalId: _nidCtrl.text,
      gender: selectedGender == SelectedGender.male
          ? Gender.male
          : Gender.female, // استخدم Gender من cubit
    );

    // TODO: ابعت البيانات للسيرفر أو روح للخطوة التالية
    Navigator.pushNamed(context, kSignUpBirthDateRoute);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.locale;

    return Container(
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      height: context.screenHeight * .80,
      width: context.screenWidth,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          topRight: Radius.circular(35),
        ),
      ),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // عنوان مرحبًا + "في جاهز"
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: t.translate("welcome"),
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
              ),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  t.translate("sign_up_desc")!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF808080),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // صورة شخصية (موحدة كـ profile)
              _SectionTitle(t.translate("personal_pic")!),
              const SizedBox(height: 8),
              Row(
                children: [
                  UploadCard(
                    slot: ImageSlot.profile, // 👈 موحّد
                    label: t.translate("personal_pic")!,
                    width: context.screenWidth * .4,
                    height: 120,
                    onTapPick: () => _chooseAndPick(ImageSlot.profile),
                    onRemove: () => context.read<SignUpUiCubit>().removeImage(
                      ImageSlot.profile,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // الرقم القومي
              _SectionTitle(t.translate("national_id")!),
              const SizedBox(height: 8),
              GahezTextField(
                controller: _nidCtrl,
                focusNode: _nidFocus,
                hint: t.translate("enter_national_id")!,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(14),
                ],
                validator: (value) {
                  final v = (value ?? '').trim();
                  if (v.isEmpty) {
                    return context.locale.translate("err_nid_required") ??
                        "من فضلك أدخل الرقم القومي";
                  }
                  if (v.length != 14) {
                    return context.locale.translate("err_nid_length") ??
                        "الرقم القومي يجب أن يكون 14 رقمًا";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // إثبات الهوية
              _SectionTitle(t.translate("identity_prove")!),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: UploadCard(
                      slot: ImageSlot.idFront,
                      label: t.translate("identity_prove_front")!,
                      height: 90,
                      onTapPick: () => _chooseAndPick(ImageSlot.idFront),
                      onRemove: () => context.read<SignUpUiCubit>().removeImage(
                        ImageSlot.idFront,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: UploadCard(
                      slot: ImageSlot.idBack,
                      label: t.translate("identity_prove_back")!,
                      height: 90,
                      onTapPick: () => _chooseAndPick(ImageSlot.idBack),
                      onRemove: () => context.read<SignUpUiCubit>().removeImage(
                        ImageSlot.idBack,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // النوع
              _SectionTitle(t.translate("gender")!),
              const SizedBox(height: 4),
              Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  children: [
                    _SimpleRadio(
                      label: t.translate("male")!,
                      value: SelectedGender.male,
                      groupValue: selectedGender,
                      onChanged: (g) => setState(() => selectedGender = g!),
                    ),
                    const Spacer(),
                    _SimpleRadio(
                      label: t.translate("female")!,
                      value: SelectedGender.female,
                      groupValue: selectedGender,
                      onChanged: (g) => setState(() => selectedGender = g!),
                    ),
                    SizedBox(width: context.screenWidth * .1),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // زر استمرار
              CustomButton(
                btnText: t.translate("continue")!,
                onPressed: _submit,
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

// ================== Widgets بسيطة للمظهر ==================

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textDirection: TextDirection.rtl,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _SimpleRadio extends StatelessWidget {
  const _SimpleRadio({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  final String label;
  final SelectedGender value;
  final SelectedGender groupValue;
  final ValueChanged<SelectedGender?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<SelectedGender>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: kPrimaryColor,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _PickTile extends StatelessWidget {
  const _PickTile({
    required this.icon,
    required this.label,
    required this.source,
  });

  final IconData icon;
  final String label;
  final ImageSource source;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () => Navigator.pop(context, source),
    );
  }
}
