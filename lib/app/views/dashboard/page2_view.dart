import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard/dashboard_controller.dart';
import '../../theme/app_theme.dart';

class Page2View extends GetView<DashboardController> {
  const Page2View({super.key});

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
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                children: [
                  _pageHeading(context, theme),
                  const SizedBox(height: 18),
                  _searchRow(theme),
                  const SizedBox(height: 10),
                  _filters(theme),
                  const SizedBox(height: 16),
                  _accountList(theme),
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
                  'Chart of Accounts',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'scalewala · main',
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
          SizedBox(
            width: 36,
            height: 36,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.notifications_none,
                    color: theme.textLightBlue, size: 21),
                Positioned(
                  top: 4,
                  right: 4,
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

  Widget _pageHeading(BuildContext context, CustomTheme theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Chart of Accounts',
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Obx(
                () => Text(
                  'Business Unit: ${controller.businessUnit.value} · Hierarchy & codes',
                  style: TextStyle(
                    color: theme.textLightGray,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        OutlinedButton.icon(
          onPressed: () {},
          icon: Icon(Icons.account_tree_outlined,
              color: theme.textLightBlue, size: 17),
          label: Text(
            'Tree',
            style: TextStyle(
              color: theme.textDefault,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.bgLight,
            side: BorderSide(color: theme.borderLightGray),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
          ),
        ),
        const SizedBox(width: 6),
        ElevatedButton.icon(
          onPressed: () => _openNewAccountDialog(context, theme),
          icon: Icon(Icons.add, color: theme.textWhiteLight, size: 18),
          label: Text(
            'New',
            style: TextStyle(
              color: theme.textWhiteLight,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryColor,
            foregroundColor: theme.textWhiteLight,
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
          ),
        ),
      ],
    );
  }

  void _openNewAccountDialog(BuildContext context, CustomTheme theme) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => _NewAccountDialog(theme: theme),
    );
  }

  Widget _searchRow(CustomTheme theme) {
    return Row(
      children: [
        SizedBox(
          width: 64,
          child: TextFormField(
            initialValue: controller.businessUnit.value,
            textAlign: TextAlign.center,
            onChanged: controller.updateBusinessUnit,
            style: TextStyle(color: theme.textDefault, fontSize: 14),
            decoration: _inputDecoration(theme, hintText: 'main'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            onChanged: controller.updateAccountSearch,
            style: TextStyle(color: theme.textDefault, fontSize: 14),
            decoration: _inputDecoration(
              theme,
              hintText: 'Search code, name, sub-type...',
              prefixIcon: Icons.search,
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(
    CustomTheme theme, {
    required String hintText,
    IconData? prefixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: theme.textLightGray),
      prefixIcon: prefixIcon == null
          ? null
          : Icon(prefixIcon, color: theme.textLightGray),
      filled: true,
      fillColor: AppColors.bgLight,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: BorderSide(color: theme.borderLightGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: BorderSide(color: theme.primaryColor),
      ),
    );
  }

  Widget _filters(CustomTheme theme) {
    return Obx(
      () => Row(
        children: [
          _filterChip(
            theme,
            label: 'All (${DashboardController.chartAccounts.length})',
            value: 'All',
          ),
          const SizedBox(width: 6),
          _filterChip(theme, label: 'Groups', value: 'Groups'),
          const SizedBox(width: 6),
          _filterChip(theme, label: 'Accounts', value: 'Accounts'),
        ],
      ),
    );
  }

  Widget _filterChip(
    CustomTheme theme, {
    required String label,
    required String value,
  }) {
    final isSelected = controller.selectedAccountFilter.value == value;

    return Material(
      color: isSelected ? theme.primaryColor : AppColors.bgLight,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: () => controller.updateAccountFilter(value),
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? theme.primaryColor : theme.borderLightGray,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? theme.textWhiteLight : theme.textLightBlue,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _accountList(CustomTheme theme) {
    return Obx(() {
      final accounts = controller.filteredAccounts;
      if (accounts.isEmpty) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            border: Border.all(color: theme.borderLightGray),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            'No accounts match your search.',
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.textLightGray),
          ),
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: AppColors.bgLight,
          border: Border.all(color: theme.borderLightGray),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            for (var index = 0; index < accounts.length; index++) ...[
              _AccountRow(account: accounts[index], theme: theme),
              if (index < accounts.length - 1)
                Divider(height: 1, color: theme.borderLightGray),
            ],
          ],
        ),
      );
    });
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

class _NewAccountDialog extends StatefulWidget {
  const _NewAccountDialog({required this.theme});

  final CustomTheme theme;

  @override
  State<_NewAccountDialog> createState() => _NewAccountDialogState();
}

class _NewAccountDialogState extends State<_NewAccountDialog> {
  String _businessUnit = 'main';
  String _accountType = 'Assets (AS)';
  String? _subAccountType;

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 820,
          maxHeight: MediaQuery.of(context).size.height - 48,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 16, 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New Account',
                          style: TextStyle(
                            color: theme.textDefault,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Create or update a Chart of Account entry',
                          style: TextStyle(
                            color: theme.textLightGray,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close, color: theme.primaryColor),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 10, 24, 18),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final useTwoColumns = constraints.maxWidth >= 600;
                    final fieldWidth = useTwoColumns
                        ? (constraints.maxWidth - 16) / 2
                        : constraints.maxWidth;

                    Widget field({
                      required String label,
                      required Widget child,
                    }) {
                      return SizedBox(
                        width: fieldWidth,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              label,
                              style: TextStyle(
                                color: theme.textLightBlue,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 7),
                            child,
                          ],
                        ),
                      );
                    }

                    final fields = [
                      field(
                        label: 'Business Unit',
                        child: DropdownButtonFormField<String>(
                          initialValue: _businessUnit,
                          items: const [
                            DropdownMenuItem(
                                value: 'main', child: Text('main')),
                          ],
                          onChanged: (value) =>
                              setState(() => _businessUnit = value ?? 'main'),
                          decoration: _dialogInputDecoration(theme),
                        ),
                      ),
                      field(
                        label: 'Account Type',
                        child: DropdownButtonFormField<String>(
                          initialValue: _accountType,
                          items: const [
                            DropdownMenuItem(
                                value: 'Assets (AS)',
                                child: Text('Assets (AS)')),
                            DropdownMenuItem(
                                value: 'Liabilities (LS)',
                                child: Text('Liabilities (LS)')),
                            DropdownMenuItem(
                                value: 'Equity (EQ)',
                                child: Text('Equity (EQ)')),
                            DropdownMenuItem(
                                value: 'Income (IN)',
                                child: Text('Income (IN)')),
                            DropdownMenuItem(
                                value: 'Expenses (EX)',
                                child: Text('Expenses (EX)')),
                          ],
                          onChanged: (value) => setState(
                              () => _accountType = value ?? _accountType),
                          decoration: _dialogInputDecoration(theme),
                        ),
                      ),
                      field(
                        label: 'Sub Account Type',
                        child: DropdownButtonFormField<String>(
                          initialValue: _subAccountType,
                          hint: const Text('-- select sub account type --'),
                          items: const [],
                          onChanged: (value) =>
                              setState(() => _subAccountType = value),
                          decoration: _dialogInputDecoration(theme),
                        ),
                      ),
                      field(
                        label: 'Account Number (AS 1000-2999)',
                        child: TextField(
                          decoration: _dialogInputDecoration(theme),
                        ),
                      ),
                      field(
                        label: 'Account Name',
                        child: TextField(
                          decoration: _dialogInputDecoration(theme),
                        ),
                      ),
                      field(
                        label: 'Account Name (Arabic)',
                        child: TextField(
                          decoration: _dialogInputDecoration(
                            theme,
                            hintText: 'Enter account name...',
                          ),
                        ),
                      ),
                    ];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (useTwoColumns)
                          Wrap(
                            spacing: 16,
                            runSpacing: 16,
                            children: fields,
                          )
                        else
                          for (var i = 0; i < fields.length; i++) ...[
                            fields[i],
                            if (i < fields.length - 1)
                              const SizedBox(height: 16),
                          ],
                        const SizedBox(height: 16),
                        Text(
                          'Description',
                          style: TextStyle(
                            color: theme.textLightBlue,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 7),
                        TextField(
                          minLines: 4,
                          maxLines: 5,
                          decoration: _dialogInputDecoration(
                            theme,
                            hintText: 'Enter account description or notes...',
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: theme.borderLightGray),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(86, 42),
                      side: BorderSide(color: theme.borderLightGray),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(86, 42),
                      backgroundColor: theme.successColor,
                      foregroundColor: theme.textWhiteLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('Save'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _dialogInputDecoration(
    CustomTheme theme, {
    String? hintText,
  }) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF9E9E9E)),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({required this.account, required this.theme});

  final ChartOfAccount account;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    final indent = switch (account.type) {
      'Sub Group' => 6.0,
      'Account' => 14.0,
      _ => 0.0,
    };

    return Padding(
      padding: EdgeInsets.fromLTRB(14 + indent, 12, 14, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      account.code,
                      style: TextStyle(
                        color: theme.primaryColor,
                        fontFamily: 'monospace',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (account.type == 'Account')
                      Text(
                        '  ·  Account',
                        style: TextStyle(
                          color: theme.primaryColor,
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      )
                    else ...[
                      const SizedBox(width: 6),
                      _AccountTypeBadge(type: account.type, theme: theme),
                    ],
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  account.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (account.isActive)
            _ActiveBadge(theme: theme)
          else
            Icon(
              account.showEditAction
                  ? Icons.edit_outlined
                  : Icons.chevron_right,
              color: theme.textLightBlue,
              size: 20,
            ),
        ],
      ),
    );
  }
}

class _AccountTypeBadge extends StatelessWidget {
  const _AccountTypeBadge({required this.type, required this.theme});

  final String type;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: theme.bgLightBlue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        type,
        style: TextStyle(
          color: theme.primaryColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ActiveBadge extends StatelessWidget {
  const _ActiveBadge({required this.theme});

  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: theme.successColor.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        'Active',
        style: TextStyle(
          color: theme.successColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
