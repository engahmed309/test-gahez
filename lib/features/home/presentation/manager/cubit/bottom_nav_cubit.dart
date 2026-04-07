import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/features/home/presentation/manager/cubit/get_all_providers_cubit.dart';
import 'package:hive/hive.dart';

import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/functions/setup_service_locator.dart';
import '../../../../auth/sign_up/presentation/manager/get_categories/get_categories_cubit.dart';
import '../../../../auth/sign_up/presentation/manager/sign_up_ui/sign_up_ui_cubit.dart';
import '../../../../chat/presentation/managers/conversations/conversations_cubit.dart';
import '../../../../chat/presentation/managers/create_conversation/create_conversation_cubit.dart';
import '../../../../chat/presentation/views/chats_screen.dart';
import '../../../../more/presentation/views/more_screen.dart';
import '../../../../services/presentation/views/all_services_screen.dart';
import '../../../../user_module/my_orders/presentation/manager/cubit/user_orders_cubit.dart';
import '../../../../user_module/my_orders/presentation/views/my_orders_view.dart';
import '../../../domain/entity/current_user_entity.dart';
import '../../screens/provider_home_screen.dart';
import '../../screens/user_home_screen.dart';

part 'bottom_nav_state.dart';

class BottomNavCubit extends Cubit<BottomNavState> {
  BottomNavCubit() : super(BottomNavInitial());

  int bottomNavIndex = 0;
  bool drawerIsOpen = false;

  final bool isProvider =
      Hive.box<CurrentUserEntity>(
        kCurrentUserBox,
      ).get(kCurrentUserBox)!.roles![0].toString().toLowerCase() ==
      "provider";
  List<Widget> userBottomNavScreens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<GetCategoriesCubit>()..getCategories(),
        ),
        BlocProvider(
          create: (context) => getIt<GetAllProvidersCubit>()..getAllProviders(),
        ),
      ],
      child: const UserHomeScreen(),
    ),

    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<UserOrdersCubit>()),
        BlocProvider(create: (context) => getIt<CreateConversationCubit>()),
      ],
      child: const MyOrdersView(),
    ),
    BlocProvider(
      create: (context) => getIt<ConversationsCubit>()
        ..getConversations(
          Hive.box<CurrentUserEntity>(
                kCurrentUserBox,
              ).get(kCurrentUserBox)!.id ??
              "",
        ),
      child: const ChatsScreen(),
    ),
    BlocProvider.value(
      value: getIt<SignUpUiCubit>(),
      child: const MoreScreen(),
    ),
  ];

  List<Widget> providerBottomNavScreens = [
    ProviderHomeScreen(),
    // For testing
    BlocProvider(
      create: (context) => getIt<ConversationsCubit>()
        ..getConversations(
          Hive.box<CurrentUserEntity>(
                kCurrentUserBox,
              ).get(kCurrentUserBox)!.id ??
              "",
        ),
      child: const ChatsScreen(),
    ),
    BlocProvider(
      create: (context) => getIt<GetCategoriesCubit>()..getCategories(),
      child: const AllServicesScreen(),
    ),
    BlocProvider.value(
      value: getIt<SignUpUiCubit>(),
      child: const MoreScreen(),
    ),
  ];
  Widget get selectedUserBottomNavScreen =>
      userBottomNavScreens[bottomNavIndex];

  Widget get selectedProviderBottomNavScreen =>
      providerBottomNavScreens[bottomNavIndex];

  ListQueue<int> navigationQueue = ListQueue();

  void updateBottomNavIndex(int value) {
    if (isClosed) return;
    if (bottomNavIndex == value) return; // لا حاجة لإعادة البناء إذا نفس القيمة
    bottomNavIndex = value;
    if (isClosed) return;
    emit(BottomNavIsChanging());
  }

  void changeDrawerState(bool value) {
    if (isClosed) return;
    emit(BottomNavInitial());
    drawerIsOpen = value;
    if (isClosed) return;
    emit(DrawerState());
  }
}
