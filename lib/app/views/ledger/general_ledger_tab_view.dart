import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ledger/ledger_workspace_controller.dart';
import '../../theme/app_theme.dart';

class GeneralLedgerTabView extends GetView<LedgerWorkspaceController> {
  const GeneralLedgerTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'General Ledger',
                      style: TextStyle(
                        color: theme.textDefault,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete transaction history and audit trail.',
                      style: TextStyle(
                        color: theme.textLightGray,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.bgLight,
                  side: BorderSide(color: theme.borderLightGray),
                  minimumSize: const Size(42, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'XL',
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  foregroundColor: theme.textWhiteLight,
                  minimumSize: const Size(56, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Print',
                  style: TextStyle(
                    color: theme.textWhiteLight,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.bgLightBlue,
              border: Border.all(color: theme.borderLightGray),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Net Change',
                        style: TextStyle(
                          color: theme.textLightBlue,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Based on selected filters',
                        style: TextStyle(
                          color: theme.textLightGray,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '+7,360.00 USD',
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.bgLight,
              border: Border.all(color: theme.borderLightGray),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'RV-2026-0189',
                        style: TextStyle(
                          color: theme.primaryColor,
                          fontFamily: 'monospace',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '15/12/2026',
                      style: TextStyle(
                        color: theme.textLightGray,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  'AS1011 · Cash Account',
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Customer receipt from Al-Noor Trading Co.',
                  style: TextStyle(
                    color: theme.textLightBlue,
                    fontSize: 12,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  child: Divider(height: 1, color: theme.borderLightGray),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _LedgerAmount(
                      label: 'Debit',
                      value: '12,500.00',
                      color: theme.textGreen,
                      theme: theme,
                    ),
                    _LedgerAmount(
                      label: 'Credit',
                      value: '0.00',
                      color: theme.textLightBlue,
                      theme: theme,
                    ),
                    _LedgerAmount(
                      label: 'Balance',
                      value: '142,850.00',
                      color: theme.textDefault,
                      theme: theme,
                      alignEnd: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LedgerAmount extends StatelessWidget {
  const _LedgerAmount({
    required this.label,
    required this.value,
    required this.color,
    required this.theme,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final Color color;
  final CustomTheme theme;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment:
            alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: theme.textLightGray, fontSize: 11),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
