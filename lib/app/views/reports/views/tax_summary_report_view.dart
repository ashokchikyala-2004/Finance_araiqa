import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/tax_summary_report_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class TaxSummaryReportView extends GetView<TaxSummaryReportController> {
  const TaxSummaryReportView({super.key});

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
              title: 'Tax Summary Report',
              subtitle: 'Sales Tax · B2B',
            ),
            Divider(height: 1, color: theme.borderLightGray),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Tax Summary',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Export CSV'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Sales tax summary · B2B · main',
                    style: TextStyle(color: theme.textLightGray),
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final narrow = constraints.maxWidth < 420;
                      final cards = [
                        _MetricCard(
                          label: 'Total Sales Amount',
                          value: '64,200.00 USD',
                          theme: theme,
                        ),
                        _MetricCard(
                          label: 'Sales Tax Liability',
                          value: '3,210.00 USD',
                          theme: theme,
                        ),
                      ];
                      return narrow
                          ? Column(
                              children: [
                                cards[0],
                                const SizedBox(height: 10),
                                cards[1],
                              ],
                            )
                          : Row(
                              children: [
                                Expanded(child: cards[0]),
                                const SizedBox(width: 10),
                                Expanded(child: cards[1]),
                              ],
                            );
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEFEF),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFF3B8B8)),
                    ),
                    child: Text(
                      'Displays tax collected for internal auditing. Use Tax Jurisdiction Export for official filings.',
                      style: TextStyle(color: theme.textDefault, height: 1.35),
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

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.theme,
  });

  final String label;
  final String value;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: theme.textLightGray)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: theme.textDefault,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
