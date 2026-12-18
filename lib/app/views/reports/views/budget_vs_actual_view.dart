import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/budget_vs_actual_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class BudgetVsActualView extends GetView<BudgetVsActualController> {
  const BudgetVsActualView({super.key});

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
              title: 'Budget vs Actual',
              subtitle: 'Performance Analysis',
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
                              'Budget vs Actual',
                              style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Performance Analysis · Business Unit: main',
                              style: TextStyle(color: theme.textLightGray),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Export XL'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: theme.borderLightGray),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'FY 2026 Operating',
                                style: TextStyle(
                                  color: theme.textDefault,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDDF7E2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Under Budget',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            const Expanded(
                              child: _ValueColumn(
                                label: 'Budget',
                                value: '180,000',
                              ),
                            ),
                            const Expanded(
                              child: _ValueColumn(
                                label: 'Actual',
                                value: '115,200',
                                valueColor: Color(0xFF0B3D91),
                              ),
                            ),
                            Expanded(
                              child: _ValueColumn(
                                label: 'Variance',
                                value: '+64,800',
                                valueColor: theme.textGreen,
                              ),
                            ),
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
}

class _ValueColumn extends StatelessWidget {
  const _ValueColumn({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
