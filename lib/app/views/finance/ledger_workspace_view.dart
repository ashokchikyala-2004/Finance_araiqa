// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../controllers/ledger/ledger_workspace_controller.dart';
// import '../../theme/app_theme.dart';
// import '../reports/views/general_ledger_tab_view.dart';
// import 'journal_entry_tab_view.dart';
// import 'petty_cash_tab_view.dart';

// class LedgerWorkspaceView extends GetView<LedgerWorkspaceController> {
//   const LedgerWorkspaceView({super.key});

//   static const _tabs = [
//     'General Ledger',
//     'Journal Entry',
//     'Petty Cash',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final theme = CustomTheme.of(context);

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: SafeArea(
//         child: Column(
//           children: [
//             _header(theme),
//             Divider(height: 1, color: theme.borderLightGray),
//             _tabBar(theme),
//             Expanded(
//               child: PageView(
//                 controller: controller.pageController,
//                 onPageChanged: controller.updateTabFromPage,
//                 children: const [
//                   GeneralLedgerTabView(),
//                   JournalEntryTabView(),
//                   PettyCashTabView(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _header(CustomTheme theme) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 36,
//             height: 36,
//             child: IconButton(
//               onPressed: Get.back,
//               padding: EdgeInsets.zero,
//               style: IconButton.styleFrom(
//                 backgroundColor: AppColors.bgLightBlueLight,
//                 side: BorderSide(color: theme.borderLightGray),
//               ),
//               icon: Icon(Icons.arrow_back, color: theme.textDefault, size: 19),
//             ),
//           ),
//           const SizedBox(width: 10),
//           _BrandMark(theme: theme),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Obx(() {
//               final index = controller.selectedTab.value;
//               final title = switch (index) {
//                 1 => 'Journal Entries',
//                 2 => 'Petty Cash Entry',
//                 _ => 'General Ledger',
//               };
//               final subtitle =
//                   index == 0 ? 'Finance Reports' : 'scalewala · main';

//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       color: theme.textDefault,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   Text(
//                     subtitle,
//                     style: TextStyle(color: theme.textLightGray, fontSize: 10),
//                   ),
//                 ],
//               );
//             }),
//           ),
//           const SizedBox(width: 8),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//             decoration: BoxDecoration(
//               color: AppColors.bgLightBlueLight,
//               border: Border.all(color: theme.borderLightGray),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               children: [
//                 Icon(Icons.calendar_today_outlined,
//                     color: theme.primaryColor, size: 13),
//                 const SizedBox(width: 4),
//                 Text(
//                   'FY 2026',
//                   style: TextStyle(
//                     color: theme.primaryColor,
//                     fontSize: 10,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 8),
//           SizedBox(
//             width: 34,
//             height: 34,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 Icon(Icons.notifications_none,
//                     color: theme.textLightBlue, size: 21),
//                 Positioned(
//                   top: 3,
//                   right: 3,
//                   child: Container(
//                     width: 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: theme.errorColor,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _tabBar(CustomTheme theme) {
//     return Obx(() {
//       final selectedTab = controller.selectedTab.value;

//       return Container(
//         margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
//         padding: const EdgeInsets.all(4),
//         decoration: BoxDecoration(
//           color: AppColors.bgLight,
//           border: Border.all(color: theme.borderLightGray),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: SizedBox(
//           height: 34,
//           child: LayoutBuilder(
//             builder: (context, constraints) {
//               final tabWidth = constraints.maxWidth / _tabs.length;

//               return Stack(
//                 children: [
//                   AnimatedPositioned(
//                     duration: const Duration(milliseconds: 300),
//                     curve: Curves.easeInOut,
//                     left: tabWidth * selectedTab,
//                     top: 0,
//                     bottom: 0,
//                     width: tabWidth,
//                     child: Container(
//                       margin: const EdgeInsets.all(1),
//                       decoration: BoxDecoration(
//                         color: theme.primaryColor,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                   ),
//                   Row(
//                     children: [
//                       for (var index = 0; index < _tabs.length; index++)
//                         Expanded(
//                           child: InkWell(
//                             onTap: () => controller.selectTab(index),
//                             borderRadius: BorderRadius.circular(8),
//                             child: SizedBox.expand(
//                               child: Center(
//                                 child: AnimatedDefaultTextStyle(
//                                   duration: const Duration(milliseconds: 220),
//                                   curve: Curves.easeInOut,
//                                   style: TextStyle(
//                                     color: selectedTab == index
//                                         ? theme.textWhiteLight
//                                         : theme.textLightBlue,
//                                     fontSize: 11,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                   child: Text(
//                                     _tabs[index],
//                                     textAlign: TextAlign.center,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       );
//     });
//   }
// }

// class _BrandMark extends StatelessWidget {
//   const _BrandMark({required this.theme});

//   final CustomTheme theme;

//   @override
//   Widget build(BuildContext context) {
//     final colors = [
//       theme.secondaryColor,
//       theme.primaryColor,
//       theme.textGreen,
//       theme.blue,
//       theme.warningColor,
//     ];

//     return SizedBox(
//       width: 24,
//       height: 24,
//       child: Stack(
//         children: [
//           Positioned(left: 0, top: 8, child: _BrandDot(color: colors[0])),
//           Positioned(left: 8, top: 0, child: _BrandDot(color: colors[1])),
//           Positioned(left: 16, top: 8, child: _BrandDot(color: colors[2])),
//           Positioned(left: 8, top: 16, child: _BrandDot(color: colors[3])),
//           Positioned(left: 8, top: 8, child: _BrandDot(color: colors[4])),
//         ],
//       ),
//     );
//   }
// }

// class _BrandDot extends StatelessWidget {
//   const _BrandDot({required this.color});

//   final Color color;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 8,
//       height: 8,
//       decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//     );
//   }
// }
