import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../custome_widgets/custom_form_dialog.dart';
import '../../theme/app_theme.dart';

class OpeningBalancesView extends StatelessWidget {
  const OpeningBalancesView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _header(theme),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Opening Balances',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () => _openCreateDialog(context, theme),
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('New'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primaryColor,
                          foregroundColor: theme.textWhiteLight,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Manage opening balances for your financial accounts',
                    style: TextStyle(color: theme.textLightGray),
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
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 100,
                              child: TextField(
                                controller: TextEditingController(text: 'main'),
                                decoration: _fieldDecoration(theme),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                decoration: _fieldDecoration(
                                  theme,
                                  hint: 'Search by voucher number...',
                                  prefix: Icons.search,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 110,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: theme.borderLightGray),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'No data to display',
                                style: TextStyle(
                                  color: theme.textDefault,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Click "New" to create your first opening balance',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: theme.textLightGray),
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
          ],
        ),
      ),
    );
  }

  Widget _header(CustomTheme theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
      child: Row(
        children: [
          IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Opening\nBalances',
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text('scalewala · main',
                    style: TextStyle(color: theme.textLightGray, fontSize: 11)),
              ],
            ),
          ),
          const Icon(Icons.calendar_today_outlined),
          const SizedBox(width: 8),
          const Icon(Icons.notifications_none),
        ],
      ),
    );
  }

  InputDecoration _fieldDecoration(CustomTheme theme,
      {String? hint, IconData? prefix}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: prefix == null ? null : Icon(prefix),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.borderLightGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.primaryColor),
      ),
    );
  }

  void _openCreateDialog(BuildContext context, CustomTheme theme) {
    showDialog<void>(
      context: context,
      builder: (_) => CustomFormDialog(
        title: 'Create Opening Balance',
        subtitle: 'Manage opening balances for your financial accounts',
        body: Column(
          children: [
            _twoFields(theme, 'Business Unit', 'main', 'Voucher Number',
                'Auto-generated'),
            const SizedBox(height: 12),
            _twoFields(
                theme, 'Branch', 'main road', 'Voucher Date', '17/12/2026'),
            const SizedBox(height: 12),
            TextField(
              maxLines: 3,
              decoration: _fieldDecoration(theme)
                  .copyWith(hintText: 'Enter remarks...'),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: theme.borderLightGray),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: TextField(
                              decoration: _fieldDecoration(theme,
                                  hint: 'Search Account...'))),
                      const SizedBox(width: 8),
                      Expanded(
                          child: TextField(
                              decoration:
                                  _fieldDecoration(theme, hint: 'Debit'))),
                      const SizedBox(width: 8),
                      Expanded(
                          child: TextField(
                              decoration:
                                  _fieldDecoration(theme, hint: 'Credit'))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                      label: const Text('Add Row')),
                ],
              ),
            ),
          ],
        ),
        actions: [
          OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel')),
          ElevatedButton(onPressed: () {}, child: const Text('Save')),
          ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  foregroundColor: Colors.white),
              child: const Text('Post')),
        ],
      ),
    );
  }

  Widget _twoFields(CustomTheme theme, String leftLabel, String leftValue,
      String rightLabel, String rightValue) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(leftLabel),
              const SizedBox(height: 6),
              TextField(
                  controller: TextEditingController(text: leftValue),
                  decoration: _fieldDecoration(theme)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(rightLabel),
              const SizedBox(height: 6),
              TextField(
                  controller: TextEditingController(text: rightValue),
                  decoration: _fieldDecoration(theme)),
            ],
          ),
        ),
      ],
    );
  }
}
