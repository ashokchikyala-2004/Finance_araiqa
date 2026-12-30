import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/trial_balance_report_controller.dart';
import '../../../theme/app_theme.dart';
import '../widgets/report_page_header.dart';

class TrialBalanceReportView extends GetView<TrialBalanceReportController> {
  const TrialBalanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const ReportPageHeader(
              title: 'Trial Balance',
              subtitle: 'As of 16-12-2026',
            ),
            Divider(height: 1, color: theme.borderLightGray),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Trial Balance',
                              style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'As of 16-12-2026',
                              style: TextStyle(
                                color: theme.textLightGray,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.bgLight,
                          side: BorderSide(color: theme.borderLightGray),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'XL',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _filterCard(theme),
                  const SizedBox(height: 18),
                  _balancesCard(theme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterCard(CustomTheme theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        border: Border.all(color: theme.borderLightGray),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Obx(
                  () => _SelectField(
                    label: 'Business Unit',
                    value: controller.businessUnit.value,
                    options: TrialBalanceReportController.businessUnits,
                    onChanged: controller.updateBusinessUnit,
                    theme: theme,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Obx(
                  () => _SelectField(
                    label: 'Report Level',
                    value: controller.reportLevel.value,
                    options: TrialBalanceReportController.reportLevels,
                    onChanged: controller.updateReportLevel,
                    theme: theme,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DateField(
                  label: 'Date From',
                  textController: controller.dateFromController,
                  theme: theme,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _DateField(
                  label: 'Date To',
                  textController: controller.dateToController,
                  theme: theme,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: controller.resetFilters,
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.bgLightBlueLight,
                side: BorderSide(color: theme.borderLightGray),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                'Reset Filters',
                style: TextStyle(
                  color: theme.textDefault,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _balancesCard(CustomTheme theme) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Container(
          padding: const EdgeInsets.all(24),
          alignment: Alignment.center,
          child: const CircularProgressIndicator(),
        );
      }
      if (controller.errorMessage.value.isNotEmpty) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            border: Border.all(color: theme.borderLightGray),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            controller.errorMessage.value,
            style: TextStyle(color: theme.errorColor),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.bgLight,
              border: Border.all(color: theme.borderLightGray),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Wrap(
              spacing: 18,
              runSpacing: 8,
              children: [
                _SummaryItem(
                  label: 'Total Debits',
                  value: _formatAmount(controller.totalDebits.value),
                  theme: theme,
                ),
                _SummaryItem(
                  label: 'Total Credits',
                  value: _formatAmount(controller.totalCredits.value),
                  theme: theme,
                ),
                _SummaryItem(
                  label: 'Difference',
                  value: _formatAmount(controller.difference.value),
                  theme: theme,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.bgLight,
              border: Border.all(color: theme.borderLightGray),
              borderRadius: BorderRadius.circular(14),
            ),
            child: controller.records.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'No trial balance records found.',
                      style: TextStyle(color: theme.textLightGray),
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Account Code')),
                        DataColumn(label: Text('Account Name')),
                        DataColumn(label: Text('Opening Debit')),
                        DataColumn(label: Text('Opening Credit')),
                        DataColumn(label: Text('Debit')),
                        DataColumn(label: Text('Credit')),
                      ],
                      rows: [
                        for (final record in controller.records)
                          DataRow(cells: [
                            DataCell(Text(_recordText(record, [
                              'account_code',
                              'sub_group_code',
                              'subGroupCode',
                              'accountCode',
                              'code'
                            ]))),
                            DataCell(Text(_recordText(record, [
                              'account_name',
                              'sub_group_name',
                              'subGroupName',
                              'accountName',
                              'name'
                            ]))),
                            DataCell(Text(_formatAmount(_recordNumber(
                                record, ['opening_debit', 'openingDebit'])))),
                            DataCell(Text(_formatAmount(_recordNumber(
                                record, ['opening_credit', 'openingCredit'])))),
                            DataCell(Text(_formatAmount(
                                _recordNumber(record, ['debit'])))),
                            DataCell(Text(_formatAmount(
                                _recordNumber(record, ['credit'])))),
                          ]),
                      ],
                    ),
                  ),
          ),
        ],
      );
    });
  }
}

String _recordText(Map<String, dynamic> record, List<String> keys) {
  for (final key in keys) {
    if (record[key] != null) return record[key].toString();
  }
  return '';
}

double _recordNumber(Map<String, dynamic> record, List<String> keys) {
  for (final key in keys) {
    final value = record[key];
    if (value is num) return value.toDouble();
    if (value != null) return double.tryParse(value.toString()) ?? 0;
  }
  return 0;
}

String _formatAmount(double value) {
  return value.toStringAsFixed(2);
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({
    required this.label,
    required this.value,
    required this.theme,
  });

  final String label;
  final String value;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: theme.textLightGray, fontSize: 12),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: theme.textDefault,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectField extends StatelessWidget {
  const _SelectField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.theme,
  });

  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String?> onChanged;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label, theme: theme),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          style: TextStyle(color: theme.textDefault, fontSize: 13),
          icon: Icon(Icons.keyboard_arrow_down, color: theme.textLightGray),
          decoration: _fieldDecoration(theme),
          items: [
            for (final option in options)
              DropdownMenuItem(value: option, child: Text(option)),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.textController,
    required this.theme,
  });

  final String label;
  final TextEditingController textController;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label: label, theme: theme),
        const SizedBox(height: 5),
        TextField(
          controller: textController,
          style: TextStyle(color: theme.textDefault, fontSize: 13),
          decoration: _fieldDecoration(theme),
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label, required this.theme});

  final String label;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: theme.textLightBlue,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

InputDecoration _fieldDecoration(CustomTheme theme) {
  return InputDecoration(
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9),
      borderSide: BorderSide(color: theme.borderLightGray),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(9),
      borderSide: BorderSide(color: theme.primaryColor),
    ),
  );
}
