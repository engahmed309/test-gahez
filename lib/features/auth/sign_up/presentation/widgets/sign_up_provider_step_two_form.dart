// lib/features/auth/sign_up/ui/sign_up_provider_step_two_form.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/helper.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../core/utils/widgets/custom_text_field.dart';
import '../manager/get_categories/get_categories_cubit.dart';
import '../manager/sign_up_ui/sign_up_ui_cubit.dart' as su; // 👈 alias مهم
import 'upload_card.dart';

class SignUpProviderStepTwoForm extends StatefulWidget {
  const SignUpProviderStepTwoForm({super.key});

  @override
  State<SignUpProviderStepTwoForm> createState() =>
      _SignUpProviderStepTwoFormState();
}

class _SignUpProviderStepTwoFormState extends State<SignUpProviderStepTwoForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _bioCtrl = TextEditingController();
  final _nidCtrl = TextEditingController();
  final _expYearsCtrl = TextEditingController();

  // النوع (من الكيوبت)
  su.Gender _gender = su.Gender.male;

  // المختارة محليًا فقط
  final List<String> _specialties = [];

  // ===== Helpers للترجمة =====
  String tr(String key) => context.locale.translate(key)!;

  @override
  void initState() {
    super.initState();
    // حمّل الكاتيجوريز مرة واحدة عند دخول الشاشة (لو مش محمّلة بالفعل)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = context.read<GetCategoriesCubit>();
      if (c.state is! GetCategoriesSuccessful) {
        c.getCategories();
      }
    });
  }

  @override
  void dispose() {
    _bioCtrl.dispose();
    _nidCtrl.dispose();
    _expYearsCtrl.dispose();
    super.dispose();
  }

  /// شيت اختيار المصدر ثم نداء الكيوبت
  Future<void> _chooseAndPick(su.ImageSlot slot) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(tr("pick_source_camera")),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(tr("pick_source_gallery")),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
        );
      },
    );
    if (source == null) return;
    await context.read<su.SignUpUiCubit>().pickImage(slot, source);
  }

  Future<void> _openSpecialtiesPicker() async {
    final Set<String> temp = {..._specialties};
    final categoriesCubit = context
        .read<GetCategoriesCubit>(); // 👈 هنمرّره صراحةً

    await showModalBottomSheet<void>(
      context: context,
      useRootNavigator: false, // تأكيد استخدام نفس النافيجيتور
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
                  top: 8,
                ),
                // 👇 BlocBuilder بياخد الـ cubit صراحةً لتفادي مشكلة الـ Inherited
                child: BlocBuilder<GetCategoriesCubit, GetCategoriesState>(
                  bloc: categoriesCubit,
                  builder: (context, state) {
                    if (state is GetCategoriesInitial ||
                        state is GetCategoriesLoading) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            tr("choose_specialty"),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Center(
                            child: CircularProgressIndicator(
                              color: kPrimaryColor,
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      );
                    }

                    if (state is GetCategoriesFailed) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            tr("choose_specialty"),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            tr("err_loading_categories"),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: categoriesCubit.getCategories,
                            child: Text(tr('retry')),
                          ),
                          const SizedBox(height: 8),
                        ],
                      );
                    }

                    final success = state as GetCategoriesSuccessful;
                    // نفترض إن الموديل: success.categories.data -> List<...> وفيها name
                    final names = success.categories.data!
                        .map((e) => (e.name ?? '').toString().trim())
                        .where((s) => s.isNotEmpty)
                        .cast<String>()
                        .toList();

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          tr("choose_specialty"),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: names.map((s) {
                            final sel = temp.contains(s);
                            return FilterChip(
                              label: Text(s),
                              selected: sel,
                              onSelected: (v) {
                                setModalState(() {
                                  if (v) {
                                    temp.add(s);
                                  } else {
                                    temp.remove(s);
                                  }
                                });
                              },
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: Text(tr('cancel')),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: kPrimaryColor,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _specialties
                                      ..clear()
                                      ..addAll(temp);
                                  });
                                  Navigator.pop(ctx);
                                },
                                child: Text(tr('save')),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _submit() {
    final okForm = _formKey.currentState?.validate() ?? false;
    if (!okForm) return;

    if (_specialties.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(tr("err_specialty_required"))));
      return;
    }

    final ui = context.read<su.SignUpUiCubit>();
    final profile = ui.fileOf(su.ImageSlot.profile);
    final idFront = ui.fileOf(su.ImageSlot.idFront);
    final idBack = ui.fileOf(su.ImageSlot.idBack);

    if (profile == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(tr("err_profile_required"))));
      return;
    }
    if (idFront == null || idBack == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(tr("err_id_images_required"))));
      return;
    }

    // ✅ حفظ بيانات البروفايدر في الكيوبت
    final years = int.tryParse(_expYearsCtrl.text.trim()) ?? 0;
    ui.setProviderProfessional(
      specialties: _specialties, // لسه String (هتتعدل backend لاحقًا)
      yearsOfExperience: years,
      bio: _bioCtrl.text.trim(),
    );
    ui.setProviderIdentity(nationalId: _nidCtrl.text.trim(), gender: _gender);

    // روح للخطوة التالية (تاريخ الميلاد)
    Navigator.pushNamed(context, kSignUpBirthDateRoute);
  }

  @override
  Widget build(BuildContext context) {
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // نبذة مختصرة
              _SectionTitle(tr("short_bio")),
              const SizedBox(height: 8),
              GahezTextField(
                controller: _bioCtrl,
                hint: tr("write_short_bio"),
                validator: (v) =>
                    (v ?? "").isEmpty ? tr("err_bio_required") : null,
              ),
              const SizedBox(height: 16),

              // التخصص
              _SectionTitle(tr("specialty")),
              const SizedBox(height: 8),
              _SpecialtyField(
                values: _specialties,
                onTap: _openSpecialtiesPicker,
                placeholder: tr('choose_specialty'),
              ),
              const SizedBox(height: 16),

              // سنوات الخبرة
              _SectionTitle(tr("experience_years")),
              const SizedBox(height: 8),
              GahezTextField(
                controller: _expYearsCtrl,
                hint: tr("enter_experience_years"),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(2),
                ],
                validator: (v) {
                  final s = (v ?? '').trim();
                  if (s.isEmpty) return tr("err_exp_required");
                  final n = int.tryParse(s);
                  if (n == null) return tr("err_exp_number");
                  if (n <= 0 || n > 30) return tr("err_exp_minmax");
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // الرقم القومي
              _SectionTitle(tr("national_id")),
              const SizedBox(height: 8),
              GahezTextField(
                controller: _nidCtrl,
                hint: tr("enter_national_id"),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(14),
                ],
                validator: (v) {
                  if ((v ?? "").isEmpty) return tr("err_nid_required");
                  if ((v ?? '').length != 14) return tr("err_nid_length");
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // الصورة الشخصية
              _SectionTitle(tr("personal_pic")),
              const SizedBox(height: 8),
              UploadCard(
                slot: su.ImageSlot.profile,
                label: tr("personal_pic"),
                width: context.screenWidth * .4,
                height: 90,
                onTapPick: () => _chooseAndPick(su.ImageSlot.profile),
                onRemove: () => context.read<su.SignUpUiCubit>().removeImage(
                  su.ImageSlot.profile,
                ),
              ),
              const SizedBox(height: 16),

              // إثبات الهوية
              _SectionTitle(tr("identity_prove")),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: UploadCard(
                      slot: su.ImageSlot.idFront,
                      label: tr("identity_prove_front"),
                      height: 90,
                      onTapPick: () => _chooseAndPick(su.ImageSlot.idFront),
                      onRemove: () => context
                          .read<su.SignUpUiCubit>()
                          .removeImage(su.ImageSlot.idFront),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: UploadCard(
                      slot: su.ImageSlot.idBack,
                      label: tr("identity_prove_back"),
                      height: 90,
                      onTapPick: () => _chooseAndPick(su.ImageSlot.idBack),
                      onRemove: () => context
                          .read<su.SignUpUiCubit>()
                          .removeImage(su.ImageSlot.idBack),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // النوع
              _SectionTitle(tr("gender")),
              Row(
                children: [
                  _SimpleRadio<su.Gender>(
                    label: tr("male"),
                    value: su.Gender.male,
                    groupValue: _gender,
                    onChanged: (g) => setState(() => _gender = g!),
                  ),
                  const Spacer(),
                  _SimpleRadio<su.Gender>(
                    label: tr("female"),
                    value: su.Gender.female,
                    groupValue: _gender,
                    onChanged: (g) => setState(() => _gender = g!),
                  ),
                  const SizedBox(width: 50),
                ],
              ),
              const SizedBox(height: 20),

              // زر الاستمرار
              CustomButton(btnText: tr("continue"), onPressed: _submit),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

/// فيلد تخصص بشكل TextField يفتح BottomSheet عند الضغط
class _SpecialtyField extends StatelessWidget {
  const _SpecialtyField({
    required this.values,
    required this.onTap,
    required this.placeholder,
  });

  final List<String> values;
  final VoidCallback onTap;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: InputDecorator(
        isEmpty: values.isEmpty,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kPrimaryColor.withOpacity(.35)),
            borderRadius: BorderRadius.circular(10),
          ),
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
        child: values.isEmpty
            ? Text(
                placeholder,
                style: const TextStyle(
                  color: Color(0xFF808080),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.33,
                ),
              )
            : Wrap(
                spacing: 6,
                runSpacing: -8,
                children: values
                    .map(
                      (e) => Chip(
                        label: Text(e),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(),
              ),
      ),
    );
  }
}

// ==== Widgets المساعدة ====

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    return Text(
      text,
      textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _SimpleRadio<T> extends StatelessWidget {
  const _SimpleRadio({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  final String label;
  final T value;
  final T groupValue;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<T>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: kPrimaryColor,
        ),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}
