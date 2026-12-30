// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../controllers/ledger/ledger_workspace_controller.dart';
// import '../../theme/app_theme.dart';

// class JournalEntryTabView extends GetView<LedgerWorkspaceController> {
//   const JournalEntryTabView({super.key});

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
//                       'Journal Entries',
//                       style: TextStyle(
//                         color: theme.textDefault,
//                         fontSize: 20,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       'Balanced entries only · main',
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
//           const SizedBox(height: 18),
//           Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(
//               color: AppColors.bgLight,
//               border: Border.all(color: theme.borderLightGray),
//               borderRadius: BorderRadius.circular(14),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         'New Journal Entry',
//                         style: TextStyle(
//                           color: theme.textDefault,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                     Text(
//                       '16/12/2026',
//                       style: TextStyle(
//                         color: theme.textLightBlue,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 14),
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Obx(
//                         () => _AccountDropdown(
//                           label: 'Debit Account',
//                           value: controller.debitAccount.value,
//                           options:
//                               LedgerWorkspaceController.debitAccountOptions,
//                           onChanged: controller.updateDebitAccount,
//                           theme: theme,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Obx(
//                         () => _AccountDropdown(
//                           label: 'Credit Account',
//                           value: controller.creditAccount.value,
//                           options:
//                               LedgerWorkspaceController.creditAccountOptions,
//                           onChanged: controller.updateCreditAccount,
//                           theme: theme,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Obx(
//                         () => _AccountDropdown(
//                           label: 'Cost Center',
//                           value: controller.costCenter.value,
//                           options: LedgerWorkspaceController.costCenterOptions,
//                           onChanged: controller.updateCostCenter,
//                           theme: theme,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: _AmountField(
//                         controller: controller,
//                         theme: theme,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 14),
//                 Divider(height: 1, color: theme.borderLightGray),
//                 const SizedBox(height: 8),
//                 Obx(
//                   () => Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           'Totals: Dr ${controller.formattedJournalAmount} · '
//                           'Cr ${controller.formattedJournalAmount}',
//                           style: TextStyle(
//                             color: theme.textLightGray,
//                             fontSize: 11,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 6),
//                         decoration: BoxDecoration(
//                           color: theme.successColor.withValues(alpha: 0.2),
//                           borderRadius: BorderRadius.circular(18),
//                         ),
//                         child: Text(
//                           'Balanced',
//                           style: TextStyle(
//                             color: theme.textDefault,
//                             fontSize: 11,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: theme.primaryColor,
//                     foregroundColor: theme.textWhiteLight,
//                     padding: const EdgeInsets.symmetric(vertical: 13),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(9),
//                     ),
//                   ),
//                   child: Text(
//                     'Save Entry',
//                     style: TextStyle(
//                       color: theme.textWhiteLight,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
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
// }

// class _AccountDropdown extends StatelessWidget {
//   const _AccountDropdown({
//     required this.label,
//     required this.value,
//     required this.options,
//     required this.onChanged,
//     required this.theme,
//   });

//   final String label;
//   final String value;
//   final List<String> options;
//   final ValueChanged<String?> onChanged;
//   final CustomTheme theme;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           style: TextStyle(
//             color: theme.textLightBlue,
//             fontSize: 11,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         const SizedBox(height: 5),
//         DropdownButtonFormField<String>(
//           initialValue: value,
//           isExpanded: true,
//           icon: Icon(Icons.keyboard_arrow_down, color: theme.textLightBlue),
//           style: TextStyle(color: theme.textDefault, fontSize: 12),
//           decoration: InputDecoration(
//             isDense: true,
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(9),
//               borderSide: BorderSide(color: theme.borderLightGray),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(9),
//               borderSide: BorderSide(color: theme.primaryColor),
//             ),
//           ),
//           items: [
//             for (final option in options)
//               DropdownMenuItem(
//                 value: option,
//                 child: Text(
//                   option,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//           ],
//           onChanged: onChanged,
//         ),
//       ],
//     );
//   }
// }

// class _AmountField extends StatelessWidget {
//   const _AmountField({
//     required this.controller,
//     required this.theme,
//   });

//   final LedgerWorkspaceController controller;
//   final CustomTheme theme;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Amount (USD)',
//           style: TextStyle(
//             color: theme.textLightBlue,
//             fontSize: 11,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         const SizedBox(height: 5),
//         TextField(
//           controller: controller.amountController,
//           keyboardType: const TextInputType.numberWithOptions(decimal: true),
//           onChanged: controller.updateJournalAmount,
//           style: TextStyle(color: theme.textDefault, fontSize: 12),
//           decoration: InputDecoration(
//             isDense: true,
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(9),
//               borderSide: BorderSide(color: theme.borderLightGray),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(9),
//               borderSide: BorderSide(color: theme.primaryColor),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
