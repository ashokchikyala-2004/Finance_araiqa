import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LedgerWorkspaceController extends GetxController {
  final selectedTab = 0.obs;
  final pageController = PageController();
  final debitAccount = '5020 · Office Expense'.obs;
  final creditAccount = 'AS1012 · Petty Cash'.obs;
  final costCenter = 'main road'.obs;
  final journalAmount = '500.00'.obs;
  final amountController = TextEditingController(text: '500.00');

  static const debitAccountOptions = [
    '5020 · Office Expense',
    '5010 · Supplies Expense',
    '5030 · Travel Expense',
  ];

  static const creditAccountOptions = [
    'AS1012 · Petty Cash',
    'AS1020 · Bank Accounts',
  ];

  static const costCenterOptions = [
    'main road',
    'Administration',
    'Operations',
  ];

  void selectTab(int index) {
    if (index < 0 || index >= 3) {
      return;
    }

    selectedTab.value = index;
    if (pageController.hasClients && pageController.page?.round() != index) {
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void updateTabFromPage(int index) {
    selectedTab.value = index;
  }

  void updateDebitAccount(String? value) {
    if (value != null) {
      debitAccount.value = value;
    }
  }

  void updateCreditAccount(String? value) {
    if (value != null) {
      creditAccount.value = value;
    }
  }

  void updateCostCenter(String? value) {
    if (value != null) {
      costCenter.value = value;
    }
  }

  void updateJournalAmount(String value) {
    journalAmount.value = value;
  }

  double get parsedJournalAmount =>
      double.tryParse(journalAmount.value.trim()) ?? 0;

  String get formattedJournalAmount => parsedJournalAmount.toStringAsFixed(2);

  @override
  void onClose() {
    pageController.dispose();
    amountController.dispose();
    super.onClose();
  }
}
