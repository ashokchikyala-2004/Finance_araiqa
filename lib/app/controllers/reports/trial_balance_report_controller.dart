import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrialBalanceReportController extends GetxController {
  final businessUnit = 'main'.obs;
  final reportLevel = 'Account Level'.obs;
  final dateFromController = TextEditingController(text: '01/12/2026');
  final dateToController = TextEditingController(text: '16/12/2026');

  static const businessUnits = ['main', 'administration', 'operations'];
  static const reportLevels = [
    'Group Level',
    'Sub Group Level',
    'Account Level',
  ];

  void updateBusinessUnit(String? value) {
    if (value != null) {
      businessUnit.value = value;
    }
  }

  void updateReportLevel(String? value) {
    if (value != null) {
      reportLevel.value = value;
    }
  }

  void resetFilters() {
    businessUnit.value = businessUnits.first;
    reportLevel.value = reportLevels.last;
    dateFromController.text = '01/12/2026';
    dateToController.text = '16/12/2026';
  }

  @override
  void onClose() {
    dateFromController.dispose();
    dateToController.dispose();
    super.onClose();
  }
}
