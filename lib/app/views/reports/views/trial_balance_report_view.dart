import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/trial_balance_report_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class TrialBalanceReportView extends GetView<TrialBalanceReportController> {
  const TrialBalanceReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const DashboardNavigationBar(),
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
                          'Print',
                          style: TextStyle(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        border: Border.all(color: theme.borderLightGray),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          _BalanceRow(
            label: '1010 · Cash & Bank',
            value: 'Dr 142,850.00',
            valueColor: theme.textGreen,
            theme: theme,
          ),
          Divider(height: 1, color: theme.borderLightGray),
          _BalanceRow(
            label: '2010 · Accounts Payable',
            value: 'Cr 19,450.00',
            valueColor: theme.errorColor,
            theme: theme,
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

class _BalanceRow extends StatelessWidget {
  const _BalanceRow({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.theme,
  });

  final String label;
  final String value;
  final Color valueColor;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: theme.textDefault,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
