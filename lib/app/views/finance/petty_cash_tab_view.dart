// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../controllers/ledger/ledger_workspace_controller.dart';
// import '../../theme/app_theme.dart';

// class PettyCashTabView extends GetView<LedgerWorkspaceController> {
//   const PettyCashTabView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = CustomTheme.of(context);

//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Petty Cash Entry',
//                       style: TextStyle(
//                         color: theme.textDefault,
//                         fontSize: 20,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       'Record and manage petty cash expenses',
//                       style: TextStyle(
//                         color: theme.textLightGray,
//                         fontSize: 11,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 8),
//               ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: Icon(Icons.add, color: theme.textWhiteLight, size: 17),
//                 label: Text(
//                   'New Entry',
//                   style: TextStyle(
//                     color: theme.textWhiteLight,
//                     fontSize: 11,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: theme.primaryColor,
//                   foregroundColor: theme.textWhiteLight,
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: AppColors.bgLight,
//               border: Border.all(color: theme.borderLightGray),
//               borderRadius: BorderRadius.circular(14),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'AS1012 · Main Petty Cash Float',
//                   style: TextStyle(
//                     color: theme.textLightBlue,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   '2,160.00 USD',
//                   style: TextStyle(
//                     color: theme.textDefault,
//                     fontSize: 27,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 10),
//                   child: Divider(height: 1, color: theme.borderLightGray),
//                 ),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         'Float Limit: 2,500.00 USD',
//                         style: TextStyle(
//                           color: theme.textLightGray,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ),
//                     Text(
//                       '86% available',
//                       style: TextStyle(
//                         color: theme.textGreen,
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             'Recent Petty Cash Vouchers',
//             style: TextStyle(
//               color: theme.textDefault,
//               fontSize: 17,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           const SizedBox(height: 10),
//           Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(
//               color: AppColors.bgLight,
//               border: Border.all(color: theme.borderLightGray),
//               borderRadius: BorderRadius.circular(13),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'PC-2026-0081',
//                         style: TextStyle(
//                           color: theme.primaryColor,
//                           fontFamily: 'monospace',
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(height: 7),
//                       Text(
//                         'Courier & Stationery',
//                         style: TextStyle(
//                           color: theme.textDefault,
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   '-120.00 USD',
//                   style: TextStyle(
//                     color: theme.errorColor,
//                     fontSize: 17,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
