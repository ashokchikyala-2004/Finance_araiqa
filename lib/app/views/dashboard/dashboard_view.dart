import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard/dashboard_controller.dart';
import '../../theme/app_theme.dart';
import 'dashboard_navigation_bar.dart';
import 'page1_view.dart';
import 'page2_view.dart';
import 'page3_view.dart';
import 'page4_view.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  static const List<Widget> _pages = [
    Page1View(),
    Page2View(),
    Page3View(),
    Page4View(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: const DashboardNavigationBar(),
    );
  }
}
