import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard/dashboard_controller.dart';
import '../../custome_widgets/logout.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';

class Page4View extends GetView<DashboardController> {
  const Page4View({super.key});

  static const _reports = [
    _FinanceReport(
      icon: Icons.menu_book_outlined,
      title: 'General Ledger',
      description: 'Complete transaction history & audit trail',
      colorIndex: 0,
      route: Routes.ledgerWorkspace,
    ),
    _FinanceReport(
      icon: Icons.balance_outlined,
      title: 'Trial Balance',
      description: 'Account-level debit & credit balances',
      colorIndex: 1,
      route: Routes.trialBalanceReport,
    ),
    _FinanceReport(
      icon: Icons.trending_up,
      title: 'Profit & Loss Statement',
      description: 'Financial performance across business unit',
      colorIndex: 2,
      route: Routes.profitLossReport,
    ),
    _FinanceReport(
      icon: Icons.account_balance_outlined,
      title: 'Balance Sheet',
      description: 'Statement of Financial Position',
      colorIndex: 0,
      route: Routes.balanceSheetReport,
    ),
    _FinanceReport(
      icon: Icons.waves,
      title: 'Cash Flow Statement',
      description: 'Operating, investing & financing flows',
      colorIndex: 2,
      route: Routes.cashFlowReport,
    ),
    _FinanceReport(
      icon: Icons.description_outlined,
      title: 'Tax Summary Report',
      description: 'Sales tax summary for fiscal period',
      colorIndex: 1,
      route: Routes.taxSummaryReport,
    ),
    _FinanceReport(
      icon: Icons.analytics_outlined,
      title: 'Profitability Analysis',
      description: 'Analyze sales & profitability by item',
      colorIndex: 2,
      route: Routes.profitabilityAnalysis,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        child: Column(
          children: [
            _header(theme),
            Divider(height: 1, color: theme.borderLightGray),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                children: [
                  Text(
                    'Finance Reports',
                    style: TextStyle(
                      color: theme.textDefault,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'All 8 accounting, tax, cash flow, and variance reports.',
                    style: TextStyle(
                      color: theme.textLightGray,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (final report in _reports)
                    _ReportCard(
                      report: report,
                      color: _reportColor(theme, report.colorIndex),
                      theme: theme,
                      onTap: report.route == null
                          ? null
                          : () => Get.toNamed(report.route!),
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
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          _BrandMark(theme: theme),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Finance Reports',
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Insights · FY 2026',
                  style: TextStyle(
                    color: theme.textLightGray,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.bgLightBlueLight,
              border: Border.all(color: theme.borderLightGray),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    color: theme.primaryColor, size: 13),
                const SizedBox(width: 4),
                Text(
                  'FY 2026',
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Logout',
            onPressed: logout,
            icon: Icon(
              Icons.logout,
              color: theme.textLightBlue,
              size: 20,
            ),
          ),
          SizedBox(
            width: 32,
            height: 32,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.notifications_none,
                    color: theme.textLightBlue, size: 20),
                Positioned(
                  top: 3,
                  right: 3,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: theme.errorColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _reportColor(CustomTheme theme, int index) {
    return [
      theme.primaryColor,
      theme.blue,
      theme.textGreen,
      theme.warningColor,
    ][index];
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.theme});

  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    final colors = [
      theme.secondaryColor,
      theme.primaryColor,
      theme.textGreen,
      theme.blue,
      theme.warningColor,
    ];

    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        children: [
          Positioned(left: 0, top: 10, child: _BrandDot(color: colors[0])),
          Positioned(left: 10, top: 0, child: _BrandDot(color: colors[1])),
          Positioned(left: 20, top: 10, child: _BrandDot(color: colors[2])),
          Positioned(left: 10, top: 20, child: _BrandDot(color: colors[3])),
          Positioned(left: 10, top: 10, child: _BrandDot(color: colors[4])),
        ],
      ),
    );
  }
}

class _BrandDot extends StatelessWidget {
  const _BrandDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({
    required this.report,
    required this.color,
    required this.theme,
    this.onTap,
  });

  final _FinanceReport report;
  final Color color;
  final CustomTheme theme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.bgLight,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: theme.borderLightGray),
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: theme.bgLightBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(report.icon, color: color, size: 19),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        report.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.textDefault,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        report.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.textLightGray,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.chevron_right, color: theme.textLightBlue, size: 19),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FinanceReport {
  const _FinanceReport({
    required this.icon,
    required this.title,
    required this.description,
    required this.colorIndex,
    this.route,
  });

  final IconData icon;
  final String title;
  final String description;
  final int colorIndex;
  final String? route;
}
