import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_app_bar.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';
import 'package:gahez_egypt/features/auth/sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';

import '../../../home/data/models/get_all_providers_model/datum.dart';
import '../managers/cubit/create_service_cubit.dart';
import '../widgets/custom_date_picker.dart';
import '../widgets/service_images_section.dart';
import '../widgets/services_drop_down.dart';

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key, required this.providerData});
  final ProviderData providerData;

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedService;
  DateTime? _selectedDate;
  final _descCtrl = TextEditingController();
  String? _serviceError; // لعرض خطأ الدروب داون

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  String? _descValidator(String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) {
      return context.locale.translate('field_required') ?? 'هذا الحقل مطلوب';
    }
    if (text.length < 10) {
      return context.locale.translate('min_chars_10') ?? 'الحد الأدنى 10 أحرف';
    }
    return null;
  }

  String? _dateValidator(DateTime? v) {
    if (v == null) {
      return context.locale.translate('field_required') ?? 'هذا الحقل مطلوب';
    }
    return null;
  }

  bool _validateImages(BuildContext context) {
    final imgs = context.read<SignUpUiCubit>().state.serviceImages;
    if (imgs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.locale.translate('please_add_one_image') ??
                'من فضلك أضف صورة واحدة على الأقل',
          ),
        ),
      );
      return false;
    }
    return true;
  }

  void _onSubmit() {
    // تحقّق دروب داون يدويًا
    setState(() {
      _serviceError = (_selectedService == null || _selectedService!.isEmpty)
          ? (context.locale.translate('field_required') ?? 'هذا الحقل مطلوب')
          : null;
    });

    final formOk = _formKey.currentState?.validate() ?? false;
    final imagesOk = _validateImages(context);

    if (!formOk || !imagesOk || _serviceError != null) return;

    final images = context.read<SignUpUiCubit>().state.serviceImages;
    context.read<CreateServiceCubit>().createService(
      title: _descCtrl.text.trim(),
      providerId: widget.providerData.id,
      categoryId: _selectedService!,
      description: _descCtrl.text.trim(),
      images: images,
      sendImagesArray: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = widget.providerData.serviceCategories ?? [];
    final entries = categories
        .where((c) => c.id != null && c.name != null)
        .map(
          (c) => DropdownMenuEntry<String>(
            value: c.id!, // 👈 ده اللي هنبعته للـ backend
            label: c.name!, // 👈 ده اللي بيظهر للمستخدم
          ),
        )
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          CustomAppBar(
            appBarTitle: Text(
              context.locale.translate('create_service') ?? 'تأكيد الخدمة',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            hasArrow: true,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // الدروب داون + خطأ لو فيه
                    ServiceDropDown(
                      entries: entries,
                      value: _selectedService,
                      onSelected: (v) => setState(() {
                        _selectedService = v;
                        _serviceError = null;
                      }),
                      errorText: _serviceError,
                    ),

                    const SizedBox(height: 16),

                    // تاريخ كـ FormField
                    CustomDatePicker(
                      value: _selectedDate,
                      onChanged: (d) => setState(() => _selectedDate = d),
                      validator: _dateValidator,
                    ),
                    const SizedBox(height: 16),

                    // الوصف: TextFormField بفاليديشن
                    TextFormField(
                      cursorColor: kPrimaryColor,
                      controller: _descCtrl,
                      minLines: 5,
                      maxLines: 5,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        hintText:
                            context.locale.translate('enter_short_desc') ??
                            context.locale.translate('service_name_placeholder') ??
                                'اسم الخدمة / وصف مختصر',
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: kPrimaryColor.withOpacity(0.35),
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: kPrimaryColor.withOpacity(0.35),
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                      validator: _descValidator,
                    ),
                    const SizedBox(height: 16),

                    // عنوان “إضافة صورة”
                    Row(
                      children: [
                        Container(
                          width: 3,
                          height: 18,
                          margin: const EdgeInsetsDirectional.only(end: 6),
                          color: kPrimaryColor,
                        ),
                        Text(
                          context.locale.translate('add_images') ??
                              context.locale.translate('add_image') ?? 'إضافة صورة',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // سكشن الصور
                    const ServiceImagesSection(maxCount: 5),

                    const SizedBox(height: 24),

                    // زر الطباعة/التأكيد
                    BlocConsumer<CreateServiceCubit, CreateServiceState>(
                      listener: (context, state) {
                        if (state is CreateServiceSuccessful) {
                          Navigator.pushReplacementNamed(
                            context,
                            kCongratsRoute,
                            arguments: kCreateServiceRoute,
                          );
                        } else if (state is CreateServiceFailed) {
                          context.showSnackBar(
                            state.message,
                            backGroundColor: Colors.red,
                          );
                        }
                      },
                      builder: (context, state) {
                        return state is CreateServiceLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: kPrimaryColor,
                                ),
                              )
                            : CustomButton(
                                onPressed: _onSubmit,
                                btnText:
                                    context.locale.translate('book_service') ??
                                    'book_service',
                              );
                      },
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
