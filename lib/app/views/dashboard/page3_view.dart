import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/dashboard/accounts_payable_controller.dart';
import '../../controllers/dashboard/accounts_receivable_controller.dart';
import '../../controllers/dashboard/dashboard_controller.dart';
import '../../theme/app_theme.dart';

class Page3View extends GetView<DashboardController> {
  const Page3View({super.key});

  AccountsPayableController get payableController =>
      Get.find<AccountsPayableController>();

  AccountsReceivableController get receivableController =>
      Get.find<AccountsReceivableController>();

  static const _receivableVoucher = _VoucherData(
    title: 'Receipt Voucher',
    description: 'Record and manage customer payments.',
    action: 'New Receipt',
    reference: 'RV-2026-0189',
    party: 'Al-Noor Trading Co.',
    transaction: '15/12/2026 · TRN 100482910',
    amount: '+12,500.00 USD',
  );

  static const _payableVoucher = _VoucherData(
    title: 'Vendor Payments',
    description: 'Track settlements, bank transfers, and cheque issuances.',
    action: 'New Payment',
    reference: 'PV-2026-0112',
    party: 'Atlas Office Supplies',
    transaction: '15/12/2026 · TRN 100482911',
    amount: '-8,750.00 USD',
  );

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
            _voucherTabs(theme),
            Expanded(
              child: PageView(
                controller: controller.voucherPageController,
                onPageChanged: controller.updateVoucherTabFromPage,
                children: [
                  _payablePage(theme),
                  _receivablePage(theme),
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
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          SizedBox(
            width: 34,
            height: 34,
            child: IconButton(
              onPressed: () => controller.updateIndex(0),
              padding: EdgeInsets.zero,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.bgLightBlueLight,
                side: BorderSide(color: theme.borderLightGray),
              ),
              icon: Icon(Icons.arrow_back, color: theme.textDefault, size: 18),
            ),
          ),
          const SizedBox(width: 8),
          _BrandMark(theme: theme),
          const SizedBox(width: 8),
          Expanded(
            child: Obx(() {
              final isReceivable = controller.selectedVoucherTab.value == 1;
              final payableTitle =
                  switch (payableController.selectedPayableTab.value) {
                1 => 'Supplier Ledger',
                2 => 'AP Aging',
                _ => 'Vendor Payments',
              };
              final receivableTitle =
                  switch (receivableController.selectedReceivableTab.value) {
                1 => 'Customer Ledger',
                2 => 'AR Aging',
                _ => 'Receipt Voucher',
              };
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isReceivable ? receivableTitle : payableTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.textDefault,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    isReceivable ? 'Accounts Receivable' : 'Accounts Payable',
                    style: TextStyle(
                      color: theme.textLightGray,
                      fontSize: 10,
                    ),
                  ),
                ],
              );
            }),
          ),
          const SizedBox(width: 6),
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
          const SizedBox(width: 6),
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

  Widget _voucherTabs(CustomTheme theme) {
    return Obx(() {
      final selectedTab = controller.selectedVoucherTab.value;

      return Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.bgLight,
          border: Border.all(color: theme.borderLightGray),
          borderRadius: BorderRadius.circular(10),
        ),
        child: SizedBox(
          height: 34,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final tabWidth = constraints.maxWidth / 2;

              return Stack(
                children: [
                  AnimatedPositioned(
                    key: const ValueKey('voucher-tab-indicator'),
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    left: tabWidth * selectedTab,
                    top: 0,
                    bottom: 0,
                    width: tabWidth,
                    child: Container(
                      margin: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: theme.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      _voucherTab(theme, label: 'Accounts Payable', index: 0),
                      _voucherTab(
                        theme,
                        label: 'Accounts Receivable',
                        index: 1,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      );
    });
  }

  Widget _voucherTab(
    CustomTheme theme, {
    required String label,
    required int index,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () => controller.updateVoucherTab(index),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: SizedBox.expand(
            child: Center(
              child: Obx(() {
                final isSelected = controller.selectedVoucherTab.value == index;
                return AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  style: TextStyle(
                    color:
                        isSelected ? theme.textWhiteLight : theme.textLightBlue,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                  child: Text(label, textAlign: TextAlign.center),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _payablePage(CustomTheme theme) {
    return Column(
      children: [
        _payableTabs(theme),
        Expanded(
          child: Obx(() {
            final pages = [
              _paymentsPage(theme),
              _supplierLedgerPage(theme),
              _apAgingPage(theme),
            ];
            return IndexedStack(
              index: payableController.selectedPayableTab.value,
              children: pages,
            );
          }),
        ),
      ],
    );
  }

  Widget _payableTabs(CustomTheme theme) {
    return Obx(() {
      final selected = payableController.selectedPayableTab.value;
      return Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Row(
          children: [
            for (var index = 0; index < 3; index++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: OutlinedButton(
                    onPressed: () => payableController.updatePayableTab(index),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: selected == index
                          ? theme.primaryColor
                          : AppColors.bgLight,
                      foregroundColor: selected == index
                          ? theme.textWhiteLight
                          : theme.textDefault,
                      side: BorderSide(
                        color: selected == index
                            ? theme.primaryColor
                            : theme.borderLightGray,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text(
                      const ['Payments', 'Supplier Ledger', 'AP Aging'][index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }

  Widget _paymentsPage(CustomTheme theme) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      children: [
        _voucherHeading(theme, _payableVoucher),
        const SizedBox(height: 12),
        _paymentCard(
          theme,
          reference: 'PV-2026-0094',
          party: 'Gulf Logistics Co.',
          transaction: 'Bank Transfer · 14/12/2026',
          amount: '4,800.00 USD',
          status: 'Posted',
          statusColor: const Color(0xFFDDF7E2),
        ),
        const SizedBox(height: 10),
        _paymentCard(
          theme,
          reference: 'PV-2026-0093',
          party: 'Al-Futtaim Packaging',
          transaction: 'Cheque #4412 · 13/12/2026',
          amount: '3,250.00 USD',
          status: 'Pending',
          statusColor: const Color(0xFFFFE1D2),
        ),
      ],
    );
  }

  Widget _supplierLedgerPage(CustomTheme theme) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.borderLightGray),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'OUTSTANDING BALANCE',
                style: TextStyle(
                  color: theme.textLightBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '6,450.00 USD',
                style: TextStyle(
                  color: theme.primaryColor,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Gulf Logistics Co. · 2 invoices outstanding',
                style: TextStyle(color: theme.textLightBlue),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _apAgingPage(CustomTheme theme) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _agingCard(
              theme,
              label: 'TOTAL OVERDUE',
              value: 'US\$9,700.00',
              background: const Color(0xFFFFE7E7),
              valueColor: const Color(0xFFB00020),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _agingCard(
              theme,
              label: 'CRITICAL (80+ DAYS)',
              value: 'US\$1,800.00',
              background: const Color(0xFFFFF0DF),
              valueColor: const Color(0xFFA33A00),
            ),
          ),
        ],
      ),
    );
  }

  Widget _agingCard(
    CustomTheme theme, {
    required String label,
    required String value,
    required Color background,
    required Color valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: valueColor,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                color: valueColor,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentCard(
    CustomTheme theme, {
    required String reference,
    required String party,
    required String transaction,
    required String amount,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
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
                  reference,
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(status,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(party,
              style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 18,
                  fontWeight: FontWeight.w700)),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: Text(transaction,
                    style: TextStyle(color: theme.textLightBlue)),
              ),
              Text(amount,
                  style: TextStyle(
                      color: theme.textDefault,
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _receivablePage(CustomTheme theme) {
    return Column(
      children: [
        _receivableTabs(theme),
        Expanded(
          child: Obx(() {
            final pages = [
              _receiptVoucherPage(theme),
              _customerLedgerPage(theme),
              _arAgingPage(theme),
            ];
            return IndexedStack(
              index: receivableController.selectedReceivableTab.value,
              children: pages,
            );
          }),
        ),
      ],
    );
  }

  Widget _receivableTabs(CustomTheme theme) {
    return Obx(() {
      final selected = receivableController.selectedReceivableTab.value;
      return Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Row(
          children: [
            for (var index = 0; index < 3; index++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: OutlinedButton(
                    onPressed: () =>
                        receivableController.updateReceivableTab(index),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: selected == index
                          ? theme.primaryColor
                          : AppColors.bgLight,
                      foregroundColor: selected == index
                          ? theme.textWhiteLight
                          : theme.textDefault,
                      side: BorderSide(
                        color: selected == index
                            ? theme.primaryColor
                            : theme.borderLightGray,
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text(
                      const [
                        'Receipt Voucher',
                        'Customer Ledger',
                        'AR Aging',
                      ][index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }

  Widget _receiptVoucherPage(CustomTheme theme) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
      children: [
        _voucherHeading(theme, _receivableVoucher),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.borderLightGray),
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: theme.borderLightGray),
                  ),
                  child: const Text('main'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: theme.borderLightGray),
                  ),
                  child: const Text('main road'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _voucherCard(theme, _receivableVoucher),
        const SizedBox(height: 10),
        _voucherCard(
          theme,
          const _VoucherData(
            title: 'Receipt Voucher',
            description: '',
            action: '',
            reference: 'RV-2026-0188',
            party: 'Gulf Horizon Retail',
            transaction: '14/12/2026 · Bank Transfer',
            amount: '+4,200.00 USD',
          ),
        ),
      ],
    );
  }

  Widget _customerLedgerPage(CustomTheme theme) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.borderLightGray),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('OUTSTANDING BALANCE',
                  style: TextStyle(
                      color: theme.textLightBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(
                '5,400.00 USD',
                style: TextStyle(
                  color: theme.primaryColor,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text('Al-Noor Trading Co. · 1 invoice outstanding',
                  style: TextStyle(color: theme.textLightBlue)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.borderLightGray),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('INV-2026-0412',
                  style: TextStyle(
                      color: Color(0xFF1565C0), fontWeight: FontWeight.w600)),
              SizedBox(height: 6),
              Text('Credit Sales Invoice',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              SizedBox(height: 8),
              Text('Dr 17,900.00 · Cr 12,500.00'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _arAgingPage(CustomTheme theme) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: _agingSummaryCard(theme,
                  label: 'TOTAL OVERDUE',
                  value: '9,600.00 USD',
                  background: const Color(0xFFFFE7E7),
                  color: const Color(0xFFB00020)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _agingSummaryCard(theme,
                  label: 'CRITICAL (90+ DAYS)',
                  value: '1,200.00 USD',
                  background: const Color(0xFFFFF0DF),
                  color: const Color(0xFFA33A00)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.bgLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.borderLightGray),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Al-Noor Trading Co.',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              SizedBox(height: 8),
              Text('Current 2,200.00'),
              Text('1-60 Days 2,000.00'),
              Text('90+ Days 1,200.00',
                  style: TextStyle(color: Color(0xFFB00020))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _agingSummaryCard(
    CustomTheme theme, {
    required String label,
    required String value,
    required Color background,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 11, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value,
                style: TextStyle(
                    color: color, fontSize: 20, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _voucherHeading(CustomTheme theme, _VoucherData voucher) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                voucher.title,
                style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                voucher.description,
                style: TextStyle(
                  color: theme.textLightGray,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(Icons.add, color: theme.textWhiteLight, size: 16),
          label: Text(
            voucher.action,
            style: TextStyle(
              color: theme.textWhiteLight,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryColor,
            foregroundColor: theme.textWhiteLight,
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 11),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );
  }

  Widget _voucherCard(CustomTheme theme, _VoucherData voucher) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        border: Border.all(color: theme.borderLightGray),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  voucher.reference,
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontFamily: 'monospace',
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.successColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  'Posted',
                  style: TextStyle(
                    color: theme.textDefault,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            voucher.party,
            style: TextStyle(
              color: theme.textDefault,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Divider(height: 1, color: theme.borderLightGray),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  voucher.transaction,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: theme.textLightBlue,
                    fontSize: 9,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                voucher.amount,
                style: TextStyle(
                  color: theme.textGreen,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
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
      width: 22,
      height: 22,
      child: Stack(
        children: [
          Positioned(left: 0, top: 7, child: _BrandDot(color: colors[0])),
          Positioned(left: 7, top: 0, child: _BrandDot(color: colors[1])),
          Positioned(left: 14, top: 7, child: _BrandDot(color: colors[2])),
          Positioned(left: 7, top: 14, child: _BrandDot(color: colors[3])),
          Positioned(left: 7, top: 7, child: _BrandDot(color: colors[4])),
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
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _VoucherData {
  const _VoucherData({
    required this.title,
    required this.description,
    required this.action,
    required this.reference,
    required this.party,
    required this.transaction,
    required this.amount,
  });

  final String title;
  final String description;
  final String action;
  final String reference;
  final String party;
  final String transaction;
  final String amount;
}
