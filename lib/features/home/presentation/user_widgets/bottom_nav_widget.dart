import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/assets.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:hive/hive.dart';

import '../../../../core/utils/constants.dart';
import '../../domain/entity/current_user_entity.dart';
import '../manager/cubit/bottom_nav_cubit.dart';

class BottomNavWidget extends StatelessWidget {
  const BottomNavWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox);
    final bool isProvider =
        currentUser?.roles?.first.toLowerCase() == 'provider';

    return BlocBuilder<BottomNavCubit, BottomNavState>(
      builder: (context, state) {
        final cubit = context.read<BottomNavCubit>();
        final currentIndex = cubit.bottomNavIndex;
        final screens = isProvider
            ? cubit.providerBottomNavScreens
            : cubit.userBottomNavScreens;

        return Scaffold(
          backgroundColor: Colors.white,
          body: IndexedStack(
            index: currentIndex,
            children: screens,
          ),

          floatingActionButton: !isProvider
              ? FloatingActionButton(
                  onPressed: () {
                    Navigator.pushNamed(context, kGoogleMapRoute, arguments: "");
                  },
                  elevation: 4,
                  shape: const CircleBorder(),
                  backgroundColor: kPrimaryColor,
                  child: Image.asset(AssetsData.mapIcon),
                )
              : null,

          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

          bottomNavigationBar: SafeArea(
            child: Container(
              height: 70,
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    offset: Offset(0, -1),
                    blurRadius: 4,
                  ),
                ],
                border: Border(top: BorderSide(color: Colors.black12, width: 0.7)),
              ),
              child: BottomAppBar(
                notchMargin: 8,
                color: Colors.transparent,
                elevation: 0,
                child: isProvider
                    ? _ProviderBottomNav(
                        selected: currentIndex,
                        onTap: (index) => _onTap(context, index),
                      )
                    : _UserBottomNav(
                        selected: currentIndex,
                        onTap: (index) => _onTap(context, index),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _onTap(BuildContext context, int i) {
    BlocProvider.of<BottomNavCubit>(context).updateBottomNavIndex(i);
  }
}

// Provider Bottom Nav (4 items)
class _ProviderBottomNav extends StatelessWidget {
  final int selected;
  final Function(int) onTap;

  const _ProviderBottomNav({
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: _NavItem(
            icon: AssetsData.homeIcon,
            label: context.locale.translate("home")!,
            index: 0,
            selectedIndex: selected,
            onTap: () => onTap(0),
          ),
        ),
        Expanded(
          child: _NavItem(
            label: context.locale.translate("my_orders")!,
            icon: AssetsData.myOrders,
            index: 1,
            selectedIndex: selected,
            onTap: () => onTap(1),
          ),
        ),
        Expanded(
          child: _NavItem(
            icon: AssetsData.serviceIcon,
            label: context.locale.translate("services")!,
            index: 2,
            selectedIndex: selected,
            onTap: () => onTap(2),
          ),
        ),
        Expanded(
          child: _NavItem(
            icon: AssetsData.moreIcon,
            label: context.locale.translate("more")!,
            index: 3,
            selectedIndex: selected,
            onTap: () => onTap(3),
          ),
        ),
      ],
    );
  }
}

// User Bottom Nav (4 items with FAB in center)
class _UserBottomNav extends StatelessWidget {
  final int selected;
  final Function(int) onTap;

  const _UserBottomNav({
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // FAB takes ~56px + some margin, so we reserve 70px for it
        const fabReservedWidth = 70.0;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left side: Home and Orders
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: _NavItem(
                      icon: AssetsData.homeIcon,
                      label: context.locale.translate("home")!,
                      index: 0,
                      selectedIndex: selected,
                      onTap: () => onTap(0),
                    ),
                  ),
                  Expanded(
                    child: _NavItem(
                      label: context.locale.translate("my_orders")!,
                      icon: AssetsData.myOrders,
                      index: 1,
                      selectedIndex: selected,
                      onTap: () => onTap(1),
                    ),
                  ),
                ],
              ),
            ),

            // Center: FAB space (already handled by FloatingActionButton)
            SizedBox(width: fabReservedWidth),

            // Right side: Chats and More
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: _NavItem(
                      icon: AssetsData.messageIcon,
                      label: context.locale.translate("chats") ?? "chats",
                      index: 2,
                      selectedIndex: selected,
                      onTap: () => onTap(2),
                    ),
                  ),
                  Expanded(
                    child: _NavItem(
                      icon: AssetsData.moreIcon,
                      label: context.locale.translate("more")!,
                      index: 3,
                      selectedIndex: selected,
                      onTap: () => onTap(3),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final int index;
  final int selectedIndex;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = index == selectedIndex;
    final Color iconColor = isSelected ? kPrimaryColor : kBottomNavIconsColor;
    final Color textColor = isSelected ? kPrimaryColor : kBottomNavIconsColor;

    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              icon,
              color: iconColor,
              height: 22,
              width: 22,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 4),
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: textColor,
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  height: 1.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
