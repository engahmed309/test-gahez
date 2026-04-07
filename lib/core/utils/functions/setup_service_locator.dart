import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/auth/login/data/data_source/sign_in_remote_data_source.dart';
import '../../../features/auth/login/data/repos_impl/sign_in_repo_impl.dart';
import '../../../features/auth/login/domain/repos/sign_in_repo.dart';
import '../../../features/auth/login/domain/use_cases/sign_in_use_case.dart';
import '../../../features/auth/login/presentation/manager/cubit/sign_in_cubit.dart';
import '../../../features/auth/sign_up/data/data_source/register_remote_data_source.dart';
import '../../../features/auth/sign_up/data/repos_impl/register_repo_impl.dart';
import '../../../features/auth/sign_up/domain/repos/register_repo.dart';
import '../../../features/auth/sign_up/domain/use_cases/get_categories_use_case.dart';
import '../../../features/auth/sign_up/domain/use_cases/register_use_case.dart';
import '../../../features/auth/sign_up/presentation/manager/get_categories/get_categories_cubit.dart';
import '../../../features/auth/sign_up/presentation/manager/register_cubit/register_cubit.dart';
import '../../../features/auth/sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';
import '../../../features/chat/data/data_source/chat_remote_data_source.dart';
import '../../../features/chat/data/repos_impl/chat_reepo_impl.dart';
import '../../../features/chat/domain/repos/chats_repos.dart';
import '../../../features/chat/domain/use_cases/create_conversation_use_case.dart';
import '../../../features/chat/domain/use_cases/get_chat_messages_use_case.dart';
import '../../../features/chat/domain/use_cases/get_conversations_use_case.dart';
import '../../../features/chat/domain/use_cases/send_message_use_case.dart';
import '../../../features/chat/presentation/managers/chat_messages/chat_messages_cubit.dart';
import '../../../features/chat/presentation/managers/conversations/conversations_cubit.dart';
import '../../../features/chat/presentation/managers/create_conversation/create_conversation_cubit.dart';
import '../../../features/chat/presentation/managers/send_message/send_message_cubit.dart';
import '../../../features/home/data/data_source/get_current_user_remote_data_source.dart';
import '../../../features/home/data/repo_impl/get_current_user_repo_impl.dart';
import '../../../features/home/domain/repo/get_current_user_repo.dart';
import '../../../features/home/domain/use_cases/get_all_providers_use_case.dart';
import '../../../features/home/domain/use_cases/get_current_user_use_case.dart';
import '../../../features/home/presentation/manager/cubit/bottom_nav_cubit.dart';
import '../../../features/home/presentation/manager/cubit/current_user_cubit.dart';
import '../../../features/home/presentation/manager/cubit/get_all_providers_cubit.dart';
import '../../../features/services/data/data_source/create_service_remote_data_source.dart';
import '../../../features/services/data/repo_impl/create_service_repo_impl.dart';
import '../../../features/services/domain/repos/create_service_repo.dart';
import '../../../features/services/domain/use_cases/create_service_use_case.dart';
import '../../../features/services/presentation/managers/cubit/create_service_cubit.dart';
import '../../../features/splash/data/datasources/language_local_data_source.dart';
import '../../../features/splash/data/datasources/language_local_data_source_impl.dart';
import '../../../features/splash/data/repositories/language_repository_impl.dart';
import '../../../features/splash/domain/repositories/language_repository.dart';
import '../../../features/splash/domain/usecases/change_locale_use_case.dart';
import '../../../features/splash/domain/usecases/get_saved_lang_use_case.dart';
import '../../../features/splash/presentation/manger/locale_cubit/locale_cubit.dart';
import '../../../features/user_module/my_orders/data/data_source/user_orders_remote_data_source.dart';
import '../../../features/user_module/my_orders/data/repo_impl/user_orders_repo_impl.dart';
import '../../../features/user_module/my_orders/domain/repos/user_orders_repo.dart';
import '../../../features/user_module/my_orders/domain/use_cases/user_orders_use_case.dart';
import '../../../features/user_module/my_orders/presentation/manager/cubit/user_orders_cubit.dart';
import '../api_service.dart';
import '../network/network_request.dart';

final getIt = GetIt.instance;
Future<void> init() async {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));

  getIt.registerFactory<LocaleCubit>(
    () => LocaleCubit(
      changeLocaleUseCase: getIt.call(),
      getSavedLangUseCase: getIt.call(),
    ),
  );

  getIt.registerLazySingleton<GetSavedLangUseCase>(
    () => GetSavedLangUseCase(languageRepository: getIt.call()),
  );
  getIt.registerLazySingleton<ChangeLocaleUseCase>(
    () => ChangeLocaleUseCase(languageRepository: getIt.call()),
  );

  getIt.registerLazySingleton<LanguageRepository>(
    () => LanguageRepositoryImpl(languageLocalDataSource: getIt.call()),
  );

  getIt.registerLazySingleton<LanguageLocalDataSource>(
    () => LanguageLocalDataSourceImpl(sharedPreferences: getIt()),
  );
  getIt.registerLazySingleton<SignUpUiCubit>(() => SignUpUiCubit());

  //BottomNavCubit
  getIt.registerFactory<BottomNavCubit>(() => BottomNavCubit());
  //SignIn Feature
  getIt.registerFactory<SignInCubit>(() => SignInCubit(getIt.call()));
  getIt.registerLazySingleton<SignInUseCase>(() => SignInUseCase(getIt.call()));
  getIt.registerLazySingleton<SignInRepo>(() => SignInRepoImpl(getIt.call()));
  getIt.registerLazySingleton<SignInRemoteDataSource>(
    () => SignInRemoteDataSourceImpl(),
  );
  //GetCategories Feature
  getIt.registerFactory<GetCategoriesCubit>(
    () => GetCategoriesCubit(getIt.call()),
  );
  getIt.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<GetCategoriesRepo>(
    () => GetCategoriesRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<GetCategoriesRemoteDataSource>(
    () => GetCategoriesRemoteDataSourceImpl(),
  );
  //CurrentUser Feature
  getIt.registerFactory<CurrentUserCubit>(() => CurrentUserCubit(getIt.call()));
  getIt.registerLazySingleton<CurrentUserUseCase>(
    () => CurrentUserUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<CurrentUserRepo>(
    () => CurrentUserRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<CurrentUserRemoteDataSource>(
    () => CurrentUserRemoteDataSourceImpl(),
  );

  //Get All Providers Feature
  //CurrentUser Feature
  getIt.registerFactory<GetAllProvidersCubit>(
    () => GetAllProvidersCubit(getIt.call()),
  );
  getIt.registerLazySingleton<GetAllProvidersUseCase>(
    () => GetAllProvidersUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<GetAllProvidersRepo>(
    () => GetAllProvidersRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<GetAllProvidersRemoteDataSource>(
    () => GetAllProvidersRemoteDataSourceImpl(),
  );

  //Create service Feature
  getIt.registerFactory<CreateServiceCubit>(
    () => CreateServiceCubit(getIt.call()),
  );
  getIt.registerLazySingleton<CreateServiceUseCase>(
    () => CreateServiceUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<CreateServiceRepo>(
    () => CreateServiceRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<CreateServiceRemoteDataSource>(
    () => CreateServiceRemoteDataSourceImpl(),
  );

  //Conversations Feature
  getIt.registerFactory<ConversationsCubit>(
    () => ConversationsCubit(getIt.call()),
  );
  getIt.registerLazySingleton<ConversationsUseCase>(
    () => ConversationsUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<ConversationsRepo>(
    () => ConversationsRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<ConversationsRemoteDataSource>(
    () => ConversationsRemoteDataSourceImpl(),
  );

  //ChatMessages Feature
  getIt.registerFactory<ChatMessagesCubit>(
    () => ChatMessagesCubit(getIt.call()),
  );
  getIt.registerLazySingleton<ChatMessagesUseCase>(
    () => ChatMessagesUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<ChatMessagesRepo>(
    () => ChatMessagesRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<ChatMessagesRemoteDataSource>(
    () => ChatMessagesRemoteDataSourceImpl(),
  );
  //Send Message Feature
  getIt.registerFactory<SendMessageCubit>(() => SendMessageCubit(getIt.call()));
  getIt.registerLazySingleton<SendMessageUseCase>(
    () => SendMessageUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<SendMessageRepo>(
    () => SendMessageRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<SendMessageRemoteDataSource>(
    () => SendMessageRemoteDataSourceImpl(),
  );
  // Create Conversation Feature
  getIt.registerLazySingleton<CreateConversationUseCase>(
    () => CreateConversationUseCase(getIt.call()),
  );
  getIt.registerFactory<CreateConversationCubit>(
    () => CreateConversationCubit(getIt.call()),
  );

  getIt.registerLazySingleton<CreateConversationRepo>(
    () => CreateConversationRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<CreateConversationRemoteDataSource>(
    () => CreateConversationRemoteDataSourceImpl(),
  );
  //   User Orders  Feature
  getIt.registerFactory<UserOrdersCubit>(() => UserOrdersCubit(getIt.call()));
  getIt.registerLazySingleton<UserOrdersUseCase>(
    () => UserOrdersUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<UserOrdersRepo>(
    () => UserOrdersRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<UserOrdersRemoteDataSource>(
    () => UserOrdersRemoteDataSourceImpl(),
  );
  //Register Feature
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(getIt.call()));
  getIt.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(getIt.call()),
  );
  getIt.registerLazySingleton<RegisterRepo>(
    () => RegisterRepoImpl(getIt.call()),
  );
  getIt.registerLazySingleton<RegisterRemoteDataSource>(
    () => RegisterRemoteDataSourceImpl(),
  );
  //Network
  getIt.registerLazySingleton<NetworkRequest>(() => NetworkRequestImp());

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);
}
