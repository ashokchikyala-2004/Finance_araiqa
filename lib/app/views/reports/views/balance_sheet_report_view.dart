import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/balance_sheet_report_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class BalanceSheetReportView extends GetView<BalanceSheetReportController> {
  const BalanceSheetReportView({super.key});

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
              title: 'Balance Sheet',
              subtitle: 'Statement of financial position',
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
                              'Balance Sheet',
                              style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'As of ${BalanceSheetReportController.reportDate}',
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
                      color: AppColors.bgLight,
                      border: Border.all(color: theme.borderLightGray),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        _SummaryRow(
                          title: 'Total Assets',
                          amount: _currency(
                              BalanceSheetReportController.totalAssets),
                          icon: Icons.account_balance_wallet_outlined,
                          color: theme.primaryColor,
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _SummaryRow(
                          title: 'Total Liabilities',
                          amount: _currency(
                              BalanceSheetReportController.totalLiabilities),
                          icon: Icons.receipt_long_outlined,
                          color: theme.blue,
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _SummaryRow(
                          title: 'Total Equity',
                          amount: _currency(
                              BalanceSheetReportController.totalEquity),
                          icon: Icons.pie_chart_outline,
                          color: theme.textGreen,
                          theme: theme,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 13),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: theme.bgLightBlue,
                      border: Border.all(color: theme.borderLightBlue),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          controller.isBalanced
                              ? Icons.check_circle_outline
                              : Icons.warning_amber_rounded,
                          color: controller.isBalanced
                              ? theme.textGreen
                              : theme.errorColor,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.isBalanced
                                    ? 'Balance sheet is balanced'
                                    : 'Balance sheet is not balanced',
                                style: TextStyle(
                                  color: theme.textDefault,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Assets = Liabilities + Equity',
                                style: TextStyle(
                                  color: theme.textLightGray,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          _currency(BalanceSheetReportController.totalAssets),
                          style: TextStyle(
                            color: theme.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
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
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
    required this.theme,
  });

  final String title;
  final String amount;
  final IconData icon;
  final Color color;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: theme.bgLightBlue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 19, color: color),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: theme.textDefault,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            amount,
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

String _currency(num value) => 'USD ${value.toStringAsFixed(2)}';
