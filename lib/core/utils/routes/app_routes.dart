import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/features/auth/forget_password/presentation/views/forget_password_screen.dart';
import 'package:gahez_egypt/features/auth/sign_up/presentation/views/sign_up_view.dart';
import 'package:gahez_egypt/features/home/presentation/manager/cubit/current_user_cubit.dart';
import 'package:gahez_egypt/features/more/presentation/views/more_screen.dart';

import '../../../features/auth/forget_password/presentation/views/change_password_view.dart';
import '../../../features/auth/forget_password/presentation/views/verify_code_view.dart';
import '../../../features/auth/login/presentation/manager/cubit/sign_in_cubit.dart';
import '../../../features/auth/login/presentation/views/login_view.dart';
import '../../../features/auth/sign_up/presentation/manager/get_categories/get_categories_cubit.dart';
import '../../../features/auth/sign_up/presentation/manager/register_cubit/register_cubit.dart';
import '../../../features/auth/sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';
import '../../../features/auth/sign_up/presentation/views/accept_terms_view.dart';
import '../../../features/auth/sign_up/presentation/views/location_permissions_view.dart';
import '../../../features/auth/sign_up/presentation/views/sign_up_birth_date_view.dart';
import '../../../features/auth/sign_up/presentation/views/sign_up_provider_step_two_view.dart';
import '../../../features/auth/sign_up/presentation/views/sign_up_user_step_two_view.dart';
import '../../../features/chat/presentation/managers/chat_messages/chat_messages_cubit.dart';
import '../../../features/chat/presentation/managers/send_message/send_message_cubit.dart';
import '../../../features/chat/presentation/views/chat_details_screen.dart';
import '../../../features/home/data/models/get_all_providers_model/datum.dart';
import '../../../features/home/presentation/manager/cubit/get_all_providers_cubit.dart';
import '../../../features/home/presentation/user_widgets/bottom_nav_widget.dart';
import '../../../features/home/presentation/user_widgets/google_maps_screen.dart';
import '../../../features/home/presentation/user_widgets/provider_profile_screen.dart';
import '../../../features/onboarding/presentation/views/on_boarding_view.dart';
import '../../../features/services/presentation/managers/cubit/create_service_cubit.dart';
import '../../../features/services/presentation/views/create_service_screen.dart';
import '../../../features/splash/presentation/views/splash_screen.dart';
import '../constants.dart';
import '../functions/setup_service_locator.dart';
import '../widgets/congrats_widget.dart';

class AppRoutes {
  static Route? onGenerateRoute(RouteSettings routeSettings) {
    final args = routeSettings.arguments;

    switch (routeSettings.name) {
      case initialRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case kBottomNavRoute:
        return MaterialPageRoute(builder: (_) => const BottomNavWidget());

      case kOnBoardingRoute:
        return MaterialPageRoute(builder: (_) => const OnBoardingView());

      case kLoginRoute:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<SignInCubit>()),
              BlocProvider(create: (context) => getIt<CurrentUserCubit>()),
            ],
            child: const LoginView(),
          ),
        );

      case kForgetPasswordRoute:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());

      case kVerifyCodeScreenRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<SignUpUiCubit>(),

            child: VerifyCodeView(email: args as String),
          ),
        );

      case kChangePasswordRoute:
        return MaterialPageRoute(
          // 👇 استخدم نفس الـ instance بدون إغلاقه
          builder: (_) => BlocProvider.value(
            value: getIt<SignUpUiCubit>(),
            child: ChangePasswordView(isForgetPassword: args as bool),
          ),
        );

      case kCongratsRoute:
        return MaterialPageRoute(
          builder: (_) => CongratsWidget(screenRoute: args as String),
        );

      case kSignUpRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<SignUpUiCubit>(),
            child: const SignUpView(),
          ),
        );

      case kSignUpUserStepTwoRoute:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              // 👇 نفس الـ instance
              BlocProvider.value(value: getIt<SignUpUiCubit>()),
              // RegisterCubit ينفع يتعمل Factory عادي
              BlocProvider(create: (_) => getIt<RegisterCubit>()),
            ],
            child: const SignUpUserStepTwoView(),
          ),
        );

      case kSignUpBirthDateRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<SignUpUiCubit>(),
            child: const SignUpBirthDateView(),
          ),
        );

      case kAcceptTermsRoute:
        return MaterialPageRoute(builder: (_) => const AcceptTermsView());

      case kLocationPermissionsRoute:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<SignUpUiCubit>()), // 👈 ثابت
              BlocProvider(create: (_) => getIt<RegisterCubit>()),
            ],
            child: const LocationPermissionsView(),
          ),
        );

      case kSignUpProviderStepTwoRoute:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<SignUpUiCubit>()), // 👈 ثابت
              BlocProvider(create: (_) => getIt<RegisterCubit>()),
              BlocProvider(create: (_) => getIt<GetCategoriesCubit>()),
            ],
            child: const SignUpProviderStepTwoView(),
          ),
        );

      case kMoreScreenRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<SignUpUiCubit>(), // 👈 نفس الـ Lazy Singleton
            child: const MoreScreen(),
          ),
        );
      case kProviderProfileRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<GetAllProvidersCubit>(),
            child: ProviderProfileScreen(provider: args as ProviderData),
          ),
        );
      case kGoogleMapRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<GetAllProvidersCubit>(),
            child: GoogleMapScreen(categoryId: args as String),
          ),
        );
      case kCreateServiceRoute:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<SignUpUiCubit>()),
              BlocProvider(create: (context) => getIt<CreateServiceCubit>()),
            ],
            child: CreateServiceScreen(providerData: args as ProviderData),
          ),
        );
      case kChatDetailsRoute:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => getIt<ChatMessagesCubit>()),
              BlocProvider(create: (context) => getIt<SendMessageCubit>()),
            ],
            child: ChatDetailsScreen(args: args as Map<String, dynamic>),
          ),
        );
      default:
        return null;
    }
  }
}
