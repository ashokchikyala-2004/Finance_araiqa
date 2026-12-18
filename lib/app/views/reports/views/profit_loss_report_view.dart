import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/profit_loss_report_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class ProfitLossReportView extends GetView<ProfitLossReportController> {
  const ProfitLossReportView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    const currency = _currency;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const DashboardNavigationBar(),
      body: SafeArea(
        child: Column(
          children: [
            const ReportPageHeader(
              title: 'Profit & Loss',
              subtitle: 'Financial performance',
            ),
            Divider(height: 1, color: theme.borderLightGray),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _TitleRow(theme: theme),
                  const SizedBox(height: 14),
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
                        Row(
                          children: [
                            Icon(Icons.calendar_today_outlined,
                                size: 15, color: theme.primaryColor),
                            const SizedBox(width: 7),
                            Text(
                              '01 Dec 2026 – 16 Dec 2026',
                              style: TextStyle(
                                color: theme.textDefault,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 5),
                              decoration: BoxDecoration(
                                color: theme.bgLightBlue,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Obx(
                                () => Text(
                                  controller.basis.value,
                                  style: TextStyle(
                                    color: theme.primaryColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 17),
                        Text(
                          'Income',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 7),
                        _AmountRow(
                          title: 'Operating Revenue',
                          amount: currency(64200),
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _AmountRow(
                          title: 'Total Income',
                          amount: currency(
                            ProfitLossReportController.totalIncome,
                          ),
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
                          'Expenses',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 7),
                        _AmountRow(
                          title: 'Operating Expenses',
                          amount: currency(38450),
                          theme: theme,
                        ),
                        Divider(height: 1, color: theme.borderLightGray),
                        _AmountRow(
                          title: 'Total Expenses',
                          amount: currency(
                            ProfitLossReportController.totalExpenses,
                          ),
                          theme: theme,
                          emphasized: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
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
                                'Net Profit',
                                style: TextStyle(
                                  color: theme.textWhiteLight,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                currency(controller.netProfit),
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
                            color: theme.textWhiteLight, size: 28),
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

class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.theme});

  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profit & Loss Statement',
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'For the period ending 16 Dec 2026',
                style: TextStyle(color: theme.textLightGray, fontSize: 12),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.download_outlined, color: theme.primaryColor),
          style: IconButton.styleFrom(
            backgroundColor: AppColors.bgLight,
            side: BorderSide(color: theme.borderLightGray),
          ),
        ),
      ],
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.title,
    required this.amount,
    required this.theme,
    this.emphasized = false,
  });

  final String title;
  final String amount;
  final CustomTheme theme;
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
              color: theme.textDefault,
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
