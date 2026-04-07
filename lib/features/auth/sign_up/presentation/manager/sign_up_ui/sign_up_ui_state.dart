part of 'sign_up_ui_cubit.dart';

@immutable
class SignUpUiState {
  // Common toggle
  final bool isUser;

  // Images selected (single slots)
  final Map<ImageSlot, XFile?> files;
  final bool picking;

  // ===== User/common fields (draft across steps) =====
  final String? fullName;
  final String? email;
  final String? phoneNumber;

  final String? nationalId;
  final Gender gender;

  final DateTime? dateOfBirth;
  final bool isOver18Confirmed;

  final String? password;
  final String? confirmPassword;

  final double? latitude;
  final double? longitude;
  final String? address;

  // ===== Provider-only fields =====
  final List<String> providerSpecialties; // مؤقتًا Strings
  final int? providerYearsOfExperience;
  final String? providerBio; // BusinessDescription

  // ===== Service images (NEW) =====
  final List<XFile> serviceImages;

  const SignUpUiState({
    this.isUser = true,
    this.files = const {},
    this.picking = false,
    // user/common
    this.fullName,
    this.email,
    this.phoneNumber,
    this.nationalId,
    this.gender = Gender.male,
    this.dateOfBirth,
    this.isOver18Confirmed = false,
    this.password,
    this.confirmPassword,
    this.latitude,
    this.longitude,
    this.address,
    // provider
    this.providerSpecialties = const [],
    this.providerYearsOfExperience,
    this.providerBio,
    // new
    this.serviceImages = const [],
  });

  SignUpUiState copyWith({
    bool? isUser,
    Map<ImageSlot, XFile?>? files,
    bool? picking,
    // user/common
    String? fullName,
    String? email,
    String? phoneNumber,
    String? nationalId,
    Gender? gender,
    DateTime? dateOfBirth,
    bool? isOver18Confirmed,
    String? password,
    String? confirmPassword,
    double? latitude,
    double? longitude,
    String? address,
    // provider
    List<String>? providerSpecialties,
    int? providerYearsOfExperience,
    String? providerBio,
    // new
    List<XFile>? serviceImages,
  }) {
    return SignUpUiState(
      isUser: isUser ?? this.isUser,
      files: files ?? this.files,
      picking: picking ?? this.picking,
      // user/common
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      nationalId: nationalId ?? this.nationalId,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      isOver18Confirmed: isOver18Confirmed ?? this.isOver18Confirmed,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      // provider
      providerSpecialties: providerSpecialties ?? this.providerSpecialties,
      providerYearsOfExperience:
          providerYearsOfExperience ?? this.providerYearsOfExperience,
      providerBio: providerBio ?? this.providerBio,
      // new
      serviceImages: serviceImages ?? this.serviceImages,
    );
  }
}
