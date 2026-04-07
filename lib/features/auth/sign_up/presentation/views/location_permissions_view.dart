import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_app_bar.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../../core/utils/functions/geolocator_helper.dart';
import '../manager/register_cubit/register_cubit.dart';
import '../manager/sign_up_ui/sign_up_ui_cubit.dart';

class LocationPermissionsView extends StatelessWidget {
  const LocationPermissionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        // Register Loading
        if (state is RegisterLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(
              child: CircularProgressIndicator(color: kPrimaryColor),
            ),
          );
        } else {
          // اقفل أي لودينج مفتوح (لو موجود)
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          if (state is RegisterSuccessful) {
            // نجاح التسجيل → امسح الدرافت واذهب للتهنئة
            context.read<SignUpUiCubit>().clearAll();
            Navigator.pushNamedAndRemoveUntil(
              context,
              kCongratsRoute,
              arguments: kLocationPermissionsRoute,
              (route) => false,
            );
          } else if (state is RegisterFailed) {
            String errorMessage = state.message;
            // Translate file_missing messages
            if (errorMessage.startsWith('file_missing:')) {
              final field = errorMessage.split(':')[1];
              errorMessage =
                  context.locale.translate("file_missing") ??
                  "الملف المطلوب مفقود";
              errorMessage += ": $field";
            }
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(errorMessage)));
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ListView(
              children: [
                CustomAppBar(
                  appBarTitle: Text(
                    context.locale.translate("where_are_you")!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  hasArrow: true,
                ),
                const SizedBox(height: 16),
                Image.asset(AssetsData.location),
                const SizedBox(height: 24),

                Text(
                  context.locale.translate("enable_location")!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  context.locale.translate("enable_location_desc")!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF808080),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1.50,
                  ),
                ),
                const SizedBox(height: 24),

                CustomButton(
                  btnText: context.locale.translate("confirm")!,
                  onPressed: () async {
                    // لودينج تحديد الموقع فقط
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const Center(
                        child: CircularProgressIndicator(color: kPrimaryColor),
                      ),
                    );

                    try {
                      final gate = await ensureLocationGate(
                        requestIfNeeded: true,
                      );

                      switch (gate.state) {
                        case LocationGateState.ready:
                          try {
                            final pos = await Geolocator.getCurrentPosition(
                              desiredAccuracy: LocationAccuracy.high,
                            );
                            if (!context.mounted) return;

                            // خزّن اللات/لونج فقط في كيوبت الـ UI
                            final ui = context.read<SignUpUiCubit>();
                            ui.setUserLocation(
                              latitude: pos.latitude,
                              longitude: pos.longitude,
                              address: 'Current Location',
                            );

                            // اقفل لودينج الموقع
                            if (Navigator.canPop(context)) {
                              Navigator.pop(context);
                            }

                            // حدد السيناريو: يوزر ولا بروفايدر
                            final isUser = ui.state.isUser;

                            if (isUser) {
                              // ===== سيناريو يوزر =====
                              if (!ui.isUserPayloadReady) {
                                final missing = ui.missingUserFields().join(
                                  ', ',
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'البيانات غير مكتملة: $missing',
                                    ),
                                  ),
                                );
                                return;
                              }

                              final s = ui.state;
                              context.read<RegisterCubit>().registerUser(
                                fullName: s.fullName!,
                                email: s.email!,
                                phoneNumber: s.phoneNumber!,
                                password: s.password!,
                                confirmPassword: s.confirmPassword!,
                                nationalId: s.nationalId!,
                                dateOfBirth: s.dateOfBirth!,
                                isOver18Confirmed: s.isOver18Confirmed,
                                address: s.address ?? 'N/A',
                                latitude: s.latitude!,
                                longitude: s.longitude!,
                                avatarLocalPath: ui.pathOf(ImageSlot.profile)!,
                                idImageFrontPath: ui.pathOf(ImageSlot.idFront)!,
                                idImageBackPath: ui.pathOf(ImageSlot.idBack)!,
                              );
                            } else {
                              // ===== سيناريو بروفايدر =====
                              if (!ui.isProviderPayloadReady) {
                                final missing = ui.missingProviderFields().join(
                                  ', ',
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'البيانات غير مكتملة: $missing',
                                    ),
                                  ),
                                );
                                return;
                              }

                              final s = ui.state;
                              context.read<RegisterCubit>().registerProvider(
                                fullName: s.fullName!,
                                email: s.email!,
                                phoneNumber: s.phoneNumber!,
                                password: s.password!,
                                confirmPassword: s.confirmPassword!,
                                nationalId: s.nationalId!,
                                dateOfBirth: s.dateOfBirth!,
                                isOver18Confirmed: s.isOver18Confirmed,
                                address: s.address ?? 'N/A',
                                latitude: s.latitude!,
                                longitude: s.longitude!,
                                avatarLocalPath: ui.pathOf(ImageSlot.profile)!,
                                idImageFrontPath: ui.pathOf(ImageSlot.idFront)!,
                                idImageBackPath: ui.pathOf(ImageSlot.idBack)!,
                                specialization: "", // joined string
                                yearsOfExperience:
                                    (s.providerYearsOfExperience ?? 0)
                                        .toString(), // API expects String
                                businessAddress: "Cairo",
                                businessDescription: s.providerBio ?? "",
                                businessNames: ui.specializationAsString,
                                gender: s.gender == Gender.male
                                    ? "male"
                                    : "female",
                              );
                            }
                          } catch (e) {
                            print(e);
                            if (!context.mounted) return;
                            if (Navigator.canPop(context)) {
                              Navigator.pop(context);
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'تعذر تحديد الموقع، حاول مرة أخرى',
                                ),
                              ),
                            );
                          }
                          break;

                        case LocationGateState.serviceDisabled:
                          if (!context.mounted) return;
                          if (Navigator.canPop(context)) Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                context.locale.translate(
                                      "enable_gps_to_continue",
                                    ) ??
                                    'فعّل خدمات الموقع (GPS) للمتابعة',
                              ),
                            ),
                          );
                          await Geolocator.openLocationSettings();
                          break;

                        case LocationGateState.denied:
                          if (!context.mounted) return;
                          if (Navigator.canPop(context)) Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                context.locale.translate(
                                      "location_permission_required",
                                    ) ??
                                    'منح إذن الموقع مطلوب للمتابعة',
                              ),
                            ),
                          );
                          break;

                        case LocationGateState.deniedForever:
                          if (!context.mounted) return;
                          if (Navigator.canPop(context)) Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                context.locale.translate(
                                      "location_permission_denied_forever",
                                    ) ??
                                    'الإذن مرفوض دائمًا — افتح إعدادات التطبيق لتفعيله',
                              ),
                            ),
                          );
                          break;
                      }
                    } catch (_) {
                      if (!context.mounted) return;
                      if (Navigator.canPop(context)) Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            context.locale.translate(
                                  "location_error_unexpected",
                                ) ??
                                'حدث خطأ غير متوقع أثناء تحديد الموقع',
                          ),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
