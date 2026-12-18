import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard/dashboard_controller.dart';
import '../../routes/app_routes.dart';
import '../../theme/app_theme.dart';

class Page1View extends GetView<DashboardController> {
  const Page1View({super.key});

  static const _quickActions = [
    (
      icon: Icons.play_circle_outline,
      title: 'Opening Bal.',
      subtitle: 'Initial balances',
      actionLabel: 'Manage',
      colorIndex: 0,
    ),
    (
      icon: Icons.compare_arrows,
      title: 'Allocation',
      subtitle: 'Open invoices',
      actionLabel: 'Allocate',
      colorIndex: 1,
    ),
  ];

  static const _ledgers = [
    (
      icon: Icons.bar_chart,
      title: 'Budget',
      subtitle: 'Unit & financial year budgets',
      colorIndex: 0,
    ),
    (
      icon: Icons.history,
      title: 'Finance Period Close',
      subtitle: 'Review balances & close year',
      colorIndex: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            _header(theme),
            const SizedBox(height: 16),
            _financeCard(theme),
            const SizedBox(height: 16),
            Text(
              'Quick Actions',
              style: TextStyle(
                color: theme.textDefault,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _quickActions.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, index) {
                final action = _quickActions[index];
                return _QuickActionTile(
                  icon: action.icon,
                  title: action.title,
                  subtitle: action.subtitle,
                  actionLabel: action.actionLabel,
                  color: _accentColor(theme, action.colorIndex),
                  theme: theme,
                  onTap: () => Get.toNamed(action.title == 'Opening Bal.'
                      ? Routes.openingBalances
                      : Routes.invoiceAllocation),
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Finance Controls',
                    style: TextStyle(
                      color: theme.textDefault,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  'FY 2026',
                  style: TextStyle(
                    color: theme.textLightGray,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Column(
              children: [
                for (var index = 0; index < _ledgers.length; index++) ...[
                  _LedgerTile(
                    icon: _ledgers[index].icon,
                    title: _ledgers[index].title,
                    subtitle: _ledgers[index].subtitle,
                    color: _accentColor(theme, _ledgers[index].colorIndex),
                    theme: theme,
                    onTap: () => Get.toNamed(_ledgers[index].title == 'Budget'
                        ? Routes.budgets
                        : Routes.financePeriodClose),
                  ),
                  if (index < _ledgers.length - 1) const SizedBox(height: 8),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(CustomTheme theme) {
    return Row(
      children: [
        _BrandMark(theme: theme),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Araiqa Finance',
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'scalewala · Main',
                style: TextStyle(
                  color: theme.textLightGray,
                  fontSize: 11,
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
                  color: theme.primaryColor, size: 14),
              const SizedBox(width: 4),
              Text(
                'FY 2026',
                style: TextStyle(
                  color: theme.primaryColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            shape: BoxShape.circle,
            border: Border.all(color: theme.borderLightGray),
          ),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Icon(Icons.notifications_none,
                  color: theme.textLightBlue, size: 20),
              Positioned(
                top: 6,
                right: 7,
                child: Container(
                  width: 7,
                  height: 7,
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
    );
  }

  Widget _financeCard(CustomTheme theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Main workspace · main',
                  style: TextStyle(
                    color: theme.textWhiteLight.withValues(alpha: 0.8),
                    fontSize: 11,
                  ),
                ),
              ),
              Material(
                color: theme.secondaryColor,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  onTap: () => controller.updateIndex(1),
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Row(
                      children: [
                        Icon(Icons.account_tree_outlined,
                            color: theme.textWhiteLight, size: 14),
                        const SizedBox(width: 5),
                        Text(
                          'Accounts',
                          style: TextStyle(
                            color: theme.textWhiteLight,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'Finance',
            style: TextStyle(
              color: theme.textWhiteLight,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _FinanceAction(
                  icon: Icons.add,
                  title: 'Journal Entry',
                  subtitle: 'New voucher',
                  theme: theme,
                  onTap: () => Get.toNamed(Routes.journalEntries),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FinanceAction(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Petty Cash',
                  subtitle: 'New expense',
                  theme: theme,
                  onTap: () => Get.toNamed(Routes.pettyCashEntry),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _accentColor(CustomTheme theme, int index) {
    return [
      theme.textGreen,
      theme.primaryColor,
      theme.warningColor,
      theme.secondaryColor,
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
          Positioned(left: 0, top: 10, child: _Dot(color: colors[0])),
          Positioned(left: 10, top: 0, child: _Dot(color: colors[1])),
          Positioned(left: 20, top: 10, child: _Dot(color: colors[2])),
          Positioned(left: 10, top: 20, child: _Dot(color: colors[3])),
          Positioned(left: 10, top: 10, child: _Dot(color: colors[4])),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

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

class _FinanceAction extends StatelessWidget {
  const _FinanceAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.theme,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final CustomTheme theme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
        decoration: BoxDecoration(
          color: theme.secondaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: theme.primaryColor,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, color: theme.textWhiteLight, size: 18),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.textWhiteLight,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.textWhiteLight.withValues(alpha: 0.75),
                      fontSize: 10,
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

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.color,
    required this.theme,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final Color color;
  final CustomTheme theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bgLight,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          decoration: BoxDecoration(
            border: Border.all(color: theme.borderLightGray),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.bgLightBlueLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.textLightGray,
                  fontSize: 9,
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      actionLabel,
                      style: TextStyle(
                        color: theme.primaryColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right,
                      color: theme.textLightBlue, size: 16),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LedgerTile extends StatelessWidget {
  const _LedgerTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.theme,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final CustomTheme theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bgLight,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            border: Border.all(color: theme.borderLightGray),
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.bgLightBlueLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 19),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: theme.textDefault,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      subtitle,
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
              Icon(Icons.chevron_right, color: theme.textLightBlue, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
