import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/cash_flow_report_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class CashFlowReportView extends GetView<CashFlowReportController> {
  const CashFlowReportView({super.key});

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
              title: 'Cash Flow',
              subtitle: 'Cash movement overview',
            ),
            Divider(height: 1, color: theme.borderLightGray),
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
                            Text(
                              'Cash Flow Statement',
                              style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'For the period ending ${CashFlowReportController.periodEnd}',
                              style: TextStyle(
                                color: theme.textLightGray,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.download_outlined,
                            color: theme.primaryColor),
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.bgLight,
                          side: BorderSide(color: theme.borderLightGray),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.primaryColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Net Increase in Cash',
                                style: TextStyle(
                                  color: theme.textWhiteLight,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _currency(CashFlowReportController.netIncrease),
                                style: TextStyle(
                                  color: theme.textWhiteLight,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.trending_up,
                            color: theme.textWhiteLight, size: 27),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      border: Border.all(color: theme.borderLightGray),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        _CashRow(
                          title: 'Opening Cash Balance',
                          amount: _currency(
                              CashFlowReportController.openingBalance),
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _CashRow(
                          title: 'Net Increase in Cash',
                          amount:
                              _currency(CashFlowReportController.netIncrease),
                          theme: theme,
                          amountColor: theme.textGreen,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _CashRow(
                          title: 'Closing Cash Balance',
                          amount: _currency(
                              CashFlowReportController.closingBalance),
                          theme: theme,
                          emphasized: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      border: Border.all(color: theme.borderLightGray),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Cash Flow Activities',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        _ActivityRow(
                          title: 'Operating Activities',
                          amount: CashFlowReportController.operatingActivities,
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _ActivityRow(
                          title: 'Investing Activities',
                          amount: CashFlowReportController.investingActivities,
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _ActivityRow(
                          title: 'Financing Activities',
                          amount: CashFlowReportController.financingActivities,
                          theme: theme,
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
}

class _CashRow extends StatelessWidget {
  const _CashRow({
    required this.title,
    required this.amount,
    required this.theme,
    this.amountColor,
    this.emphasized = false,
  });

  final String title;
  final String amount;
  final CustomTheme theme;
  final Color? amountColor;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: theme.textDefault,
                fontSize: 13,
                fontWeight: emphasized ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: amountColor ?? theme.textDefault,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.title,
    required this.amount,
    required this.theme,
  });

  final String title;
  final double amount;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    final color = amount < 0
        ? theme.errorColor
        : amount > 0
            ? theme.textGreen
            : theme.textDefault;
    final prefix = amount > 0
        ? '+'
        : amount < 0
            ? '−'
            : '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(color: theme.textDefault, fontSize: 13),
            ),
          ),
          Text(
            '$prefix${_currency(amount.abs())}',
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

String _currency(num value) => 'USD ${value.toStringAsFixed(2)}';
