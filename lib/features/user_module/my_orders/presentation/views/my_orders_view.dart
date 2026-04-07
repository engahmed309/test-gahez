import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:hive/hive.dart';

import '../../../../../features/chat/presentation/managers/create_conversation/create_conversation_cubit.dart';
import '../../../../home/domain/entity/current_user_entity.dart';
import '../../../../home/presentation/user_widgets/custom_home_app_bar_widget.dart';
import '../manager/cubit/user_orders_cubit.dart';
import '../widgets/current_orders_widget.dart';
import '../widgets/previous_orders_widget.dart';

class MyOrdersView extends StatefulWidget {
  const MyOrdersView({super.key});

  @override
  State<MyOrdersView> createState() => _MyOrdersViewState();
}

class _MyOrdersViewState extends State<MyOrdersView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  String _userId = "";
  bool _navigating = false; // لمنع الـ push المكرر

  @override
  void initState() {
    super.initState();

    // هات الـ userId مرّة واحدة
    final userBox = Hive.box<CurrentUserEntity>(kCurrentUserBox);
    _userId = userBox.get(kCurrentUserBox)?.id ?? "";

    // ننده على Cubit أول ما الشاشة تفتح
    Future.microtask(() {
      if (mounted) {
        context.read<UserOrdersCubit>().getUserOrders(userId: _userId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        CustomHomeAppBar(
          title: context.locale.translate('my_orders') ?? "طلباتي",
        ),

        // تبويبات
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          width: screenWidth,
          height: 50,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTabButton(0, "الحالية"),
              _buildTabButton(1, "السابقة"),
            ],
          ),
        ),

        // المحتوى
        BlocBuilder<UserOrdersCubit, UserOrdersState>(
          builder: (context, state) {
            if (state is UserOrdersLoading) {
              return const Expanded(
                child: Center(
                  child: CircularProgressIndicator(color: kPrimaryColor),
                ),
              );
            }

            if (state is UserOrdersFailed) {
              return Center(child: Text(state.message));
            }

            if (state is UserOrdersSuccessful) {
              return Expanded(
                // 👇 Listener واحد بس على مستوى الشاشة
                child: BlocListener<CreateConversationCubit, CreateConversationState>(
                  listenWhen: (prev, curr) =>
                      curr is CreateConversationSuccessful ||
                      curr is CreateConversationFailed,
                  listener: (context, ccState) async {
                    if (ccState is CreateConversationSuccessful) {
                      if (_navigating) return;
                      _navigating = true;

                      final convId =
                          ccState.response.data?.conversationId ?? '';
                      final otherName =
                          ccState.response.data?.providerName ?? '';

                      // ارجع بـ result من ChatDetailsScreen لما يحصل تغيير يستاهل ريفريش (pop(true))
                      final changed = await Navigator.pushNamed(
                        context,
                        kChatDetailsRoute,
                        arguments: {
                          "conversationId": convId,
                          "otherUserName": otherName,
                        },
                      );

                      // حدّث الطلبات "شرطيًا": بس لو الشاشة رجعت بـ true
                      if (mounted && changed == true) {
                        context.read<UserOrdersCubit>().getUserOrders(
                          userId: _userId,
                        );
                      }

                      _navigating = false;
                    } else if (ccState is CreateConversationFailed) {
                      context.showSnackBar(
                        ccState.message,
                        backGroundColor: Colors.red,
                      );
                    }
                  },
                  child: Stack(
                    children: [
                      // المحتوى الأساسي
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: PageView(
                          controller: _pageController,
                          onPageChanged: (index) =>
                              setState(() => _currentIndex = index),
                          children: [
                            CurrentOrdersWidget(
                              currentOrders: state.userOrdersModel.data!
                                  .where((e) => e.status != 5 && e.status != 6)
                                  .toList(),
                            ),
                            PreviousOrdersWidget(
                              previousOrders: state.userOrdersModel.data!
                                  .where((e) => e.status == 5 || e.status == 6)
                                  .toList(),
                            ),
                          ],
                        ),
                      ),

                      // أوفرلاي اللودينج أثناء إنشاء محادثة (CreateConversationLoading)
                      BlocBuilder<
                        CreateConversationCubit,
                        CreateConversationState
                      >(
                        builder: (context, ccState) {
                          final isLoading =
                              ccState is CreateConversationLoading;
                          if (!isLoading) return const SizedBox.shrink();
                          return AbsorbPointer(
                            absorbing: true,
                            child: Container(
                              color: Colors.black.withOpacity(0.25),
                              alignment: Alignment.center,
                              child: const CircularProgressIndicator(
                                color: kPrimaryColor,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildTabButton(int index, String label) {
    final bool isActive = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive ? kPrimaryColor : const Color(0xffF3F2F2),
            borderRadius: index == 0
                ? BorderRadius.only(
                    topRight: context.locale.isEnLocale
                        ? const Radius.circular(0)
                        : const Radius.circular(12),
                    topLeft: context.locale.isEnLocale
                        ? const Radius.circular(12)
                        : const Radius.circular(0),
                    bottomRight: context.locale.isEnLocale
                        ? const Radius.circular(0)
                        : const Radius.circular(12),
                    bottomLeft: context.locale.isEnLocale
                        ? const Radius.circular(12)
                        : const Radius.circular(0),
                  )
                : BorderRadius.only(
                    topRight: !context.locale.isEnLocale
                        ? const Radius.circular(0)
                        : const Radius.circular(12),
                    topLeft: !context.locale.isEnLocale
                        ? const Radius.circular(12)
                        : const Radius.circular(0),
                    bottomRight: !context.locale.isEnLocale
                        ? const Radius.circular(0)
                        : const Radius.circular(12),
                    bottomLeft: !context.locale.isEnLocale
                        ? const Radius.circular(12)
                        : const Radius.circular(0),
                  ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : const Color(0xFF666666),
              fontSize: 16,
              fontWeight: FontWeight.w400,
              height: 1.50,
            ),
          ),
        ),
      ),
    );
  }
}
