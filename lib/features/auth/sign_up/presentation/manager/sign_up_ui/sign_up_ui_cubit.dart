import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

part 'sign_up_ui_state.dart';

enum ImageSlot { profile, idFront, idBack }

enum Gender { male, female }

class SignUpUiCubit extends Cubit<SignUpUiState> {
  SignUpUiCubit() : super(const SignUpUiState());

  final _picker = ImagePicker();

  // ====== Toggles ======
  void setIsUser(bool v) {
    if (isClosed) return;
    emit(state.copyWith(isUser: v));
  }

  // ====== Images (profile / id-front / id-back) ======
  Future<void> pickImage(ImageSlot slot, ImageSource source) async {
    if (isClosed) return;
    emit(state.copyWith(picking: true));
    try {
      final x = await _picker.pickImage(source: source, imageQuality: 85);
      if (isClosed) return;
      if (x != null) {
        final next = Map<ImageSlot, XFile?>.from(state.files)..[slot] = x;
        emit(state.copyWith(files: next, picking: false));
      } else {
        emit(state.copyWith(picking: false));
      }
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(picking: false));
      rethrow;
    }
  }

  void removeImage(ImageSlot slot) {
    if (isClosed) return;
    final next = Map<ImageSlot, XFile?>.from(state.files)..remove(slot);
    emit(state.copyWith(files: next));
  }

  XFile? fileOf(ImageSlot slot) => state.files[slot];
  String? pathOf(ImageSlot slot) => state.files[slot]?.path;

  // ====== Service Images (متعددة) ======
  Future<void> addServiceImageFromCamera() async {
    if (isClosed) return;
    emit(state.copyWith(picking: true));
    try {
      final x = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (isClosed) return;
      if (x != null) {
        final list = List<XFile>.from(state.serviceImages)..add(x);
        emit(state.copyWith(serviceImages: list, picking: false));
      } else {
        emit(state.copyWith(picking: false));
      }
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(picking: false));
      rethrow;
    }
  }

  Future<void> addServiceImagesFromGallery({int maxCount = 10}) async {
    if (isClosed) return;
    emit(state.copyWith(picking: true));
    try {
      final picks = await _picker.pickMultiImage(imageQuality: 85);
      if (isClosed) return;
      if (picks.isNotEmpty) {
        final merged = List<XFile>.from(state.serviceImages)..addAll(picks);
        final limited = merged.take(maxCount).toList();
        emit(state.copyWith(serviceImages: limited, picking: false));
      } else {
        emit(state.copyWith(picking: false));
      }
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(picking: false));
      rethrow;
    }
  }

  void removeServiceImageAt(int index) {
    if (isClosed) return;
    final list = List<XFile>.from(state.serviceImages)..removeAt(index);
    emit(state.copyWith(serviceImages: list));
  }

  void clearServiceImages() {
    if (isClosed) return;
    emit(state.copyWith(serviceImages: const []));
  }

  // ====== User data (خطوة 1: الاسم/الإيميل/الموبايل) ======
  void setUserBasics({
    required String fullName,
    required String email,
    required String phoneNumber,
  }) {
    if (isClosed) return;
    emit(
      state.copyWith(
        fullName: fullName.trim(),
        email: email.trim(),
        phoneNumber: phoneNumber.trim(),
      ),
    );
  }

  // ====== User data (خطوة 2: الرقم القومي + النوع) ======
  void setUserIdentity({required String nationalId, required Gender gender}) {
    if (isClosed) return;
    emit(state.copyWith(nationalId: nationalId.trim(), gender: gender));
  }

  // ====== User data (خطوة 3: تاريخ الميلاد + 18+) ======
  void setUserBirth({
    required DateTime dateOfBirth,
    required bool isOver18Confirmed,
  }) {
    if (isClosed) return;
    emit(
      state.copyWith(
        dateOfBirth: dateOfBirth,
        isOver18Confirmed: isOver18Confirmed,
      ),
    );
  }

  // ====== User data (خطوة 4: كلمة المرور) ======
  void setUserPassword({
    required String password,
    required String confirmPassword,
  }) {
    if (isClosed) return;
    emit(state.copyWith(password: password, confirmPassword: confirmPassword));
  }

  // ====== User data (خطوة 6: الموقع + عنوان نصي اختياري) ======
  void setUserLocation({
    required double latitude,
    required double longitude,
    String? address,
  }) {
    if (isClosed) return;
    emit(
      state.copyWith(
        latitude: latitude,
        longitude: longitude,
        address: (address ?? state.address)?.trim(),
      ),
    );
  }

  // ====== Provider data (خطوة 2: نبذة + تخصصات + سنوات خبرة) ======
  void setProviderProfessional({
    required List<String> specialties, // مؤقتًا Strings
    required int yearsOfExperience,
    required String bio,
  }) {
    if (isClosed) return;
    emit(
      state.copyWith(
        providerSpecialties: List<String>.from(specialties),
        providerYearsOfExperience: yearsOfExperience,
        providerBio: bio.trim(),
      ),
    );
  }

  // ====== Provider data (هوية البروفايدر: نفس الحقول العامة) ======
  void setProviderIdentity({
    required String nationalId,
    required Gender gender,
  }) {
    if (isClosed) return;
    emit(state.copyWith(nationalId: nationalId.trim(), gender: gender));
  }

  // ====== Helpers (User) ======
  bool get isUserPayloadReady {
    final s = state;
    final imgsOk =
        pathOf(ImageSlot.profile) != null &&
        pathOf(ImageSlot.idFront) != null &&
        pathOf(ImageSlot.idBack) != null;

    final nonEmpty = [
      s.fullName,
      s.email,
      s.phoneNumber,
      s.nationalId,
      s.password,
      s.confirmPassword,
      s.address,
    ].every((v) => v != null && v.trim().isNotEmpty);

    final coordsOk = s.latitude != null && s.longitude != null;
    final birthOk = s.dateOfBirth != null && (s.isOver18Confirmed == true);
    final passMatch =
        s.password != null &&
        s.confirmPassword != null &&
        s.password == s.confirmPassword;

    return imgsOk && nonEmpty && coordsOk && birthOk && passMatch;
  }

  List<String> missingUserFields() {
    final s = state;
    final missing = <String>[];
    if (s.fullName?.trim().isEmpty ?? true) missing.add('FullName');
    if (s.email?.trim().isEmpty ?? true) missing.add('Email');
    if (s.phoneNumber?.trim().isEmpty ?? true) missing.add('PhoneNumber');
    if (s.nationalId?.trim().isEmpty ?? true) missing.add('NationalId');
    if (pathOf(ImageSlot.profile) == null) missing.add('AvatarUrl');
    if (pathOf(ImageSlot.idFront) == null) missing.add('IdImageFront');
    if (pathOf(ImageSlot.idBack) == null) missing.add('IdImageBack');
    if (s.dateOfBirth == null) missing.add('DateOfBirth');
    if (s.isOver18Confirmed != true) missing.add('IsOver18Confirmed');
    if (s.password?.trim().isEmpty ?? true) missing.add('Password');
    if (s.confirmPassword?.trim().isEmpty ?? true) {
      missing.add('ConfirmPassword');
    }
    if (s.password != s.confirmPassword) missing.add('PasswordsNotMatch');
    if (s.latitude == null || s.longitude == null) missing.add('Location');
    if (s.address?.trim().isEmpty ?? true) missing.add('Address');
    return missing;
  }

  // ====== Helpers (Provider) ======
  bool get isProviderPayloadReady {
    final s = state;

    final imgsOk =
        pathOf(ImageSlot.profile) != null &&
        pathOf(ImageSlot.idFront) != null &&
        pathOf(ImageSlot.idBack) != null;

    final commonNonEmpty = [
      s.fullName,
      s.email,
      s.phoneNumber,
      s.nationalId,
      s.password,
      s.confirmPassword,
      s.address,
    ].every((v) => v != null && v.trim().isNotEmpty);

    final coordsOk = s.latitude != null && s.longitude != null;
    final birthOk = s.dateOfBirth != null && (s.isOver18Confirmed == true);
    final passMatch =
        s.password != null &&
        s.confirmPassword != null &&
        s.password == s.confirmPassword;

    final providerOk =
        (s.providerBio?.trim().isNotEmpty ?? false) &&
        s.providerSpecialties.isNotEmpty &&
        (s.providerYearsOfExperience != null &&
            s.providerYearsOfExperience! > 0);

    return imgsOk &&
        commonNonEmpty &&
        coordsOk &&
        birthOk &&
        passMatch &&
        providerOk;
  }

  List<String> missingProviderFields() {
    final s = state;
    final missing = <String>[];

    // مشتركة
    if (s.fullName?.trim().isEmpty ?? true) missing.add('FullName');
    if (s.email?.trim().isEmpty ?? true) missing.add('Email');
    if (s.phoneNumber?.trim().isEmpty ?? true) missing.add('PhoneNumber');
    if (s.nationalId?.trim().isEmpty ?? true) missing.add('NationalId');
    if (pathOf(ImageSlot.profile) == null) missing.add('AvatarUrl');
    if (pathOf(ImageSlot.idFront) == null) missing.add('IdImageFront');
    if (pathOf(ImageSlot.idBack) == null) missing.add('IdImageBack');
    if (s.dateOfBirth == null) missing.add('DateOfBirth');
    if (s.isOver18Confirmed != true) missing.add('IsOver18Confirmed');
    if (s.password?.trim().isEmpty ?? true) missing.add('Password');
    if (s.confirmPassword?.trim().isEmpty ?? true) {
      missing.add('ConfirmPassword');
    }
    if (s.password != s.confirmPassword) missing.add('PasswordsNotMatch');
    if (s.latitude == null || s.longitude == null) missing.add('Location');
    if (s.address?.trim().isEmpty ?? true) missing.add('Address');

    // خاصة بالبروفايدر
    if ((s.providerBio?.trim().isEmpty ?? true)) {
      missing.add('BusinessDescription');
    }
    if (s.providerSpecialties.isEmpty) {
      missing.add('Specialization');
    }
    if (s.providerYearsOfExperience == null ||
        s.providerYearsOfExperience! <= 0) {
      missing.add('YearsOfExperience');
    }

    return missing;
  }

  /// تحويل النوع لنص مناسب للـ API لو احتجت
  String get genderAsString =>
      state.gender == Gender.female ? 'Female' : 'Male';

  /// تحويل التخصصات لنص واحد لو الـ API عايز قيمة واحدة
  String get specializationAsString => state.providerSpecialties.join(',');

  /// Reset لسيناريو اليوزر فقط
  void clearUserDraft() {
    if (isClosed) return;
    emit(
      state.copyWith(
        fullName: null,
        email: null,
        phoneNumber: null,
        nationalId: null,
        gender: Gender.male,
        dateOfBirth: null,
        isOver18Confirmed: false,
        password: null,
        confirmPassword: null,
        latitude: null,
        longitude: null,
        address: null,
        files: {},
        // ما نمسحش serviceImages هنا إلا لو عايز
      ),
    );
  }

  /// Reset لسيناريو البروفايدر فقط
  void clearProviderDraft() {
    if (isClosed) return;
    emit(
      state.copyWith(
        providerSpecialties: const [],
        providerYearsOfExperience: null,
        providerBio: null,
      ),
    );
  }

  /// Reset شامل
  void clearAll() {
    if (isClosed) return;
    emit(const SignUpUiState());
  }
}
