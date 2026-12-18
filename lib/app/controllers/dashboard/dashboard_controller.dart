import 'package:get/get.dart';
import 'package:flutter/material.dart';

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;
  final accountSearchQuery = ''.obs;
  final selectedAccountFilter = 'All'.obs;
  final businessUnit = 'main'.obs;
  final selectedVoucherTab = 0.obs;
  final voucherPageController = PageController(initialPage: 0);

  static const chartAccounts = [
    ChartOfAccount(
      code: 'AS1000',
      name: 'Current Assets',
      type: 'Group',
      isActive: true,
    ),
    ChartOfAccount(
      code: 'AS1010',
      name: 'Cash on Hand',
      type: 'Sub Group',
      isActive: true,
    ),
    ChartOfAccount(
      code: 'AS1011',
      name: 'Cash Account',
      type: 'Account',
      showEditAction: true,
    ),
    ChartOfAccount(
      code: 'AS1012',
      name: 'Petty Cash',
      type: 'Account',
    ),
    ChartOfAccount(
      code: 'AS1020',
      name: 'Bank Accounts',
      type: 'Sub Group',
      isActive: true,
    ),
    ChartOfAccount(
      code: 'AS1031',
      name: 'Customers (AR)',
      type: 'Account',
    ),
    ChartOfAccount(
      code: 'AS1040',
      name: 'Advance to Employees',
      type: 'Sub Group',
      isActive: true,
      showEditAction: true,
    ),
    ChartOfAccount(
      code: 'AS1061',
      name: 'VAT Receivable',
      type: 'Account',
    ),
    ChartOfAccount(
      code: 'LI2000',
      name: 'Current Liabilities',
      type: 'Group',
      isActive: true,
    ),
    ChartOfAccount(
      code: 'LI2010',
      name: 'Accounts Payable',
      type: 'Account',
    ),
  ];

  void updateIndex(int index) {
    if (index >= 0 && index < 4) {
      selectedIndex.value = index;
    }
  }

  void updateAccountSearch(String query) {
    accountSearchQuery.value = query;
  }

  void updateAccountFilter(String filter) {
    selectedAccountFilter.value = filter;
  }

  void updateBusinessUnit(String unit) {
    businessUnit.value = unit;
  }

  void updateVoucherTab(int index) {
    if (index >= 0 && index < 2) {
      selectedVoucherTab.value = index;
      if (voucherPageController.hasClients &&
          voucherPageController.page?.round() != index) {
        voucherPageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  void updateVoucherTabFromPage(int index) {
    selectedVoucherTab.value = index;
  }

  @override
  void onClose() {
    voucherPageController.dispose();
    super.onClose();
  }

  List<ChartOfAccount> get filteredAccounts {
    final query = accountSearchQuery.value.trim().toLowerCase();
    final filter = selectedAccountFilter.value;

    return chartAccounts.where((account) {
      final matchesFilter = switch (filter) {
        'Groups' => account.type != 'Account',
        'Accounts' => account.type == 'Account',
        _ => true,
      };
      final matchesQuery = query.isEmpty ||
          account.code.toLowerCase().contains(query) ||
          account.name.toLowerCase().contains(query) ||
          account.type.toLowerCase().contains(query);

      return matchesFilter && matchesQuery;
    }).toList();
  }
}

class ChartOfAccount {
  const ChartOfAccount({
    required this.code,
    required this.name,
    required this.type,
    this.isActive = false,
    this.showEditAction = false,
  });

  final String code;
  final String name;
  final String type;
  final bool isActive;
  final bool showEditAction;
}
