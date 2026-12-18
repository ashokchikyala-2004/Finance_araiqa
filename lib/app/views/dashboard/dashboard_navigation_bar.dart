import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard/dashboard_controller.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';

class DashboardNavigationBar extends GetView<DashboardController> {
  const DashboardNavigationBar({super.key});

  static const _items = [
    (label: 'Home', icon: Icons.home_outlined, activeIcon: Icons.home),
    (
      label: 'Accounts',
      icon: Icons.account_tree_outlined,
      activeIcon: Icons.account_tree
    ),
    (
      label: 'Pay/Rec',
      icon: Icons.compare_arrows,
      activeIcon: Icons.swap_horiz
    ),
    (
      label: 'Reports',
      icon: Icons.bar_chart_outlined,
      activeIcon: Icons.bar_chart
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Obx(() {
      final selectedIndex = controller.selectedIndex.value;

      return Container(
        color: AppColors.bgLight,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final contentWidth = constraints.maxWidth - 16;
                final cellWidth = contentWidth / _items.length;
                final indicatorWidth = [
                  88.0,
                  112.0,
                  94.0,
                  96.0,
                ][selectedIndex]
                    .clamp(0.0, contentWidth)
                    .toDouble();
                final indicatorLeft = (cellWidth * selectedIndex +
                        (cellWidth - indicatorWidth) / 2)
                    .clamp(0.0, contentWidth - indicatorWidth)
                    .toDouble();

                return Container(
                  key: const ValueKey('dashboard-nav-track'),
                  height: 58,
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: theme.primaryColor.withValues(alpha: 0.18),
                        blurRadius: 16,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Stack(
                      children: [
                        AnimatedPositioned(
                          key: const ValueKey('dashboard-nav-indicator'),
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          left: indicatorLeft,
                          top: 6,
                          bottom: 6,
                          width: indicatorWidth,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: theme.textWhiteLight,
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            for (var index = 0; index < _items.length; index++)
                              _destination(
                                index: index,
                                selectedIndex: selectedIndex,
                                theme: theme,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
    });
  }

  Widget _destination({
    required int index,
    required int selectedIndex,
    required CustomTheme theme,
  }) {
    final item = _items[index];
    final isSelected = selectedIndex == index;

    return Expanded(
      child: Semantics(
        label: item.label,
        selected: isSelected,
        button: true,
        child: InkWell(
          key: ValueKey('dashboard-nav-${item.label}'),
          onTap: () => _selectDestination(index),
          borderRadius: BorderRadius.circular(30),
          child: SizedBox(
            height: 58,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: Icon(
                      isSelected ? item.activeIcon : item.icon,
                      key: ValueKey(isSelected),
                      size: 19,
                      color:
                          isSelected ? theme.textDefault : theme.textWhiteLight,
                    ),
                  ),
                  ClipRect(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeInOut,
                      child: isSelected
                          ? Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Text(
                                item.label,
                                maxLines: 1,
                                style: TextStyle(
                                  color: theme.textDefault,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            )
                          : const SizedBox(width: 0),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _selectDestination(int index) {
    if (Get.currentRoute != Routes.dashboard &&
        (Get.key.currentState?.canPop() ?? false)) {
      Get.until((route) => route.settings.name == Routes.dashboard);
    }
    controller.updateIndex(index);
  }
}
