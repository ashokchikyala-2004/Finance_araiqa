import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../custome_widgets/custom_form_dialog.dart';
import '../../theme/app_theme.dart';

class BudgetsView extends StatelessWidget {
  const BudgetsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 10),
              child: Row(
                children: [
                  IconButton(
                      onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Budgets',
                            style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 22,
                                fontWeight: FontWeight.w700)),
                        Text('scalewala · FY 2026',
                            style: TextStyle(
                                color: theme.textLightGray, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.calendar_today_outlined),
                  const SizedBox(width: 8),
                  const Icon(Icons.notifications_none),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Budgets',
                                style: TextStyle(
                                    color: theme.textDefault,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700)),
                            Text('Scoped to Business Unit & Financial Year.',
                                style: TextStyle(color: theme.textLightGray)),
                          ],
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => _openNewBudget(context, theme),
                        icon: const Icon(Icons.add),
                        label: const Text('New'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      border: Border.all(color: theme.borderLightGray),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('FY 2026 Operating Budget',
                                  style: TextStyle(
                                      color: theme.textDefault,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                  color: const Color(0xFFDFF3E2),
                                  borderRadius: BorderRadius.circular(18)),
                              child: const Text('Active',
                                  style: TextStyle(
                                      color: Color(0xFF23833A),
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        LinearProgressIndicator(
                          value: 0.64,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(8),
                          backgroundColor: const Color(0xFFE6E8EA),
                          color: theme.primaryColor,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Text('115,200 / 180,000 USD',
                                  style: TextStyle(
                                      color: theme.textLightGray,
                                      fontSize: 14)),
                            ),
                            Text('64% used',
                                style: TextStyle(
                                    color: theme.primaryColor,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openNewBudget(BuildContext context, CustomTheme theme) {
    showDialog<void>(
      context: context,
      builder: (_) => CustomFormDialog(
        title: 'New Budget',
        subtitle: 'Draft',
        maxWidth: 520,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: _budgetField(theme, 'Business Unit', 'main')),
                const SizedBox(width: 12),
                Expanded(
                    child: _budgetField(theme, 'Financial Year', 'FY 2026')),
              ],
            ),
            const SizedBox(height: 14),
            Text('Budget Name',
                style: TextStyle(
                    color: theme.textLightBlue,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            TextField(
              decoration: _decoration(theme)
                  .copyWith(hintText: 'e.g. Operations Budget 2026'),
            ),
          ],
        ),
        actions: [
          OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                foregroundColor: Colors.white),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _budgetField(CustomTheme theme, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: theme.textLightBlue,
                fontSize: 13,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: value),
          decoration: _decoration(theme),
        ),
      ],
    );
  }

  InputDecoration _decoration(CustomTheme theme) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF9E9E9E)),
      ),
    );
  }
}
