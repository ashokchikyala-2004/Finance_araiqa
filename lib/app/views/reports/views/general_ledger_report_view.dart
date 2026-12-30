import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/general_ledger_report_controller.dart';
import '../../../theme/app_theme.dart';

class GeneralLedgerReportView extends GetView<GeneralLedgerReportController> {
  const GeneralLedgerReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 700;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Workspace',
                            style: TextStyle(
                                color: theme.textLightGray, fontSize: 12),
                          ),
                          Icon(Icons.chevron_right,
                              size: 16, color: theme.textLightGray),
                          Text(
                            'Finance',
                            style: TextStyle(
                                color: theme.textLightGray, fontSize: 12),
                          ),
                          Icon(Icons.chevron_right,
                              size: 16, color: theme.textLightGray),
                          const Text('General Ledger',
                              style: TextStyle(fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (isNarrow)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _title(theme),
                            const SizedBox(height: 12),
                            _actions(theme),
                          ],
                        )
                      else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(child: _title(theme)),
                            _actions(theme),
                          ],
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _filters(theme, isNarrow),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Text('Net Change ',
                                  style: TextStyle(fontSize: 12)),
                              Text(
                                '${controller.periodNetChange.value.toStringAsFixed(2)} USD',
                                style: TextStyle(
                                  color: theme.primaryColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Based on selected filters',
                                style: TextStyle(
                                    color: theme.textLightGray, fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _transactionsTable(theme),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _title(CustomTheme theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          tooltip: 'Back',
          onPressed: Get.back,
          style: IconButton.styleFrom(
            backgroundColor: AppColors.bgLightBlueLight,
            side: BorderSide(color: theme.borderLightGray),
          ),
          icon: Icon(Icons.arrow_back, color: theme.textDefault, size: 19),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'General Ledger',
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Complete transaction history and audit trail.',
                style: TextStyle(color: theme.textLightGray),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _actions(CustomTheme theme) {
    return Wrap(
      spacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.description_outlined, size: 18),
          label: const Text('Export XL'),
        ),
      ],
    );
  }

  Widget _filters(CustomTheme theme, bool isNarrow) {
    final fields = [
      _filterField(
        theme,
        'Business Unit',
        'main',
        GeneralLedgerReportController.businessUnits,
      ),
      _filterField(
        theme,
        'Account Filter',
        'All Accounts',
        GeneralLedgerReportController.accountFilters,
      ),
      _dateField(theme, 'From Date'),
      _dateField(theme, 'To Date'),
    ];

    if (isNarrow) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.bgLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            for (var i = 0; i < fields.length; i++) ...[
              fields[i],
              if (i != fields.length - 1) const SizedBox(height: 10),
            ],
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(child: fields[0]),
          const SizedBox(width: 12),
          Expanded(child: fields[1]),
          const SizedBox(width: 12),
          Expanded(child: fields[2]),
          const SizedBox(width: 12),
          Expanded(child: fields[3]),
        ],
      ),
    );
  }

  Widget _filterField(
    CustomTheme theme,
    String label,
    String value,
    List<String> options,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: theme.textLightGray, fontSize: 12)),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            isDense: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          items: options
              .map((option) =>
                  DropdownMenuItem(value: option, child: Text(option)))
              .toList(),
          onChanged: (_) {},
        ),
      ],
    );
  }

  Widget _dateField(CustomTheme theme, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: theme.textLightGray, fontSize: 12)),
        const SizedBox(height: 5),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            isDense: true,
            hintText: 'dd/mm/yyyy',
            suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _transactionsTable(CustomTheme theme) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          ),
        );
      }
      if (controller.errorMessage.value.isNotEmpty) {
        return Text(
          controller.errorMessage.value,
          style: TextStyle(color: theme.errorColor),
        );
      }
      if (controller.entries.isEmpty) {
        return const Text('No transactions found for this selection');
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 900,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.bgLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: theme.borderLightGray),
            ),
            child: Column(
              children: [
                Container(
                  height: 46,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F3F5),
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    border: Border(
                      bottom: BorderSide(color: theme.borderLightGray),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Expanded(flex: 2, child: Text('Date')),
                      Expanded(flex: 2, child: Text('Transaction No.')),
                      Expanded(flex: 3, child: Text('Account')),
                      Expanded(flex: 3, child: Text('Description')),
                      Expanded(flex: 2, child: Text('Debit')),
                      Expanded(flex: 2, child: Text('Credit')),
                      Expanded(flex: 2, child: Text('Balance')),
                    ],
                  ),
                ),
                for (final entry in controller.entries)
                  Container(
                    constraints: const BoxConstraints(minHeight: 54),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: theme.borderLightGray),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(flex: 2, child: Text(entry.date)),
                        Expanded(flex: 2, child: Text(entry.transactionNo)),
                        Expanded(
                          flex: 3,
                          child: Text(
                            '${entry.accountCode} · ${entry.accountName}',
                          ),
                        ),
                        Expanded(flex: 3, child: Text(entry.description)),
                        Expanded(
                          flex: 2,
                          child: Text(entry.debit.toStringAsFixed(2)),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(entry.credit.toStringAsFixed(2)),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(entry.balance.toStringAsFixed(2)),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
