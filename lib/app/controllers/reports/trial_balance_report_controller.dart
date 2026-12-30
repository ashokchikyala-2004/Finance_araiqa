import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_new_app/app/helpers/secure_store.dart';
import 'package:my_new_app/app/repositories/reports/general_ledger_report_repository.dart';

class TrialBalanceReportController extends GetxController {
  final businessUnit = 'main'.obs;
  final reportLevel = 'Account Level'.obs;
  final dateFromController = TextEditingController(text: '01/12/2026');
  final dateToController = TextEditingController(text: '16/12/2026');
  final records = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final totalDebits = 0.0.obs;
  final totalCredits = 0.0.obs;
  final difference = 0.0.obs;

  final TrialBalanceReportRepository _repository =
      TrialBalanceReportRepository();

  static const businessUnits = ['main', 'administration', 'operations'];
  static const reportLevels = [
    'Account Level',
    'Group Level',
    'Sub-Group Level',
  ];

  @override
  void onInit() {
    super.onInit();
    fetchTrialBalance();
  }

  void updateBusinessUnit(String? value) {
    if (value != null && businessUnit.value != value) {
      businessUnit.value = value;
      fetchTrialBalance();
    }
  }

  void updateReportLevel(String? value) {
    if (value != null && reportLevel.value != value) {
      reportLevel.value = value;
      fetchTrialBalance();
    }
  }

  void resetFilters() {
    businessUnit.value = businessUnits.first;
    reportLevel.value = reportLevels.first;
    dateFromController.text = '01/12/2026';
    dateToController.text = '16/12/2026';
    fetchTrialBalance();
  }

  String _levelParameter(String level) {
    switch (level) {
      case 'Group Level':
        return 'group';
      case 'Sub-Group Level':
        return 'subgroup';
      default:
        return 'account';
    }
  }

  String? _findValue(dynamic source, List<String> keys) {
    if (source is Map) {
      for (final key in keys) {
        final value = source[key];
        if (value != null) return value.toString();
      }
      for (final entry in source.entries) {
        if (entry.value is Map || entry.value is List) {
          final found = _findValue(entry.value, keys);
          if (found != null) return found;
        }
      }
    } else if (source is List) {
      for (final item in source) {
        final found = _findValue(item, keys);
        if (found != null) return found;
      }
    }
    return null;
  }

  String _apiDate(String value) {
    final parts = value.split('/');
    if (parts.length == 3) {
      return '${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}';
    }
    return value;
  }

  double _number(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  Future<void> fetchTrialBalance() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final loginDetailsJson =
          await FlutterSecureStore().secureStorage.read(key: 'loginDetails');
      if (loginDetailsJson == null) {
        errorMessage.value = 'Login details not found.';
        return;
      }

      final loginDetails = jsonDecode(loginDetailsJson) as Map<String, dynamic>;
      final orgId = _findValue(loginDetails, ['org_id', 'organization_id']);
      final organization = loginDetails['organization'];
      final organizationId =
          organization is Map ? organization['id']?.toString() : null;
      final resolvedOrgId = organizationId ?? orgId;

      if (resolvedOrgId == null || resolvedOrgId.isEmpty) {
        errorMessage.value = 'Organization not found.';
        return;
      }

      final settingsResponse =
          await _repository.getFinanceSettings(orgId: resolvedOrgId);
      dynamic settingsPayload = settingsResponse;
      try {
        if (settingsResponse != null && settingsResponse.data != null) {
          settingsPayload = settingsResponse.data;
        }
      } catch (_) {}
      if (settingsPayload is String) {
        settingsPayload = jsonDecode(settingsPayload);
      }

      List<dynamic>? fiscalYears;
      if (settingsPayload is Map) {
        final data = settingsPayload['data'];
        if (data is Map) {
          fiscalYears =
              data['fiscalYears'] as List? ?? data['fiscal_years'] as List?;
        } else {
          fiscalYears = settingsPayload['fiscalYears'] as List? ??
              settingsPayload['fiscal_years'] as List?;
        }
      }

      if (fiscalYears == null || fiscalYears.isEmpty) {
        errorMessage.value =
            'Fiscal year not found in finance settings response.';
        return;
      }

      final selectedUnit = businessUnit.value.toLowerCase();
      final matchingUnitYears = fiscalYears.whereType<Map>().where((year) {
        final unitName =
            (year['businessUnitName'] ?? year['business_unit_name'])
                ?.toString()
                .toLowerCase();
        return unitName == selectedUnit;
      }).toList();
      final unitYears = matchingUnitYears.isEmpty
          ? fiscalYears.whereType<Map>().toList()
          : matchingUnitYears;
      final fiscalYear = unitYears.cast<Map>().firstWhere(
            (year) =>
                (year['name']?.toString().contains('2026') ?? false) ||
                (year['name']?.toString().toLowerCase().contains('fy 2026') ??
                    false),
            orElse: () => unitYears.first,
          );
      final fiscalYearId = fiscalYear['id']?.toString();
      final fiscalYearBusinessUnitId =
          fiscalYear['businessUnitId']?.toString() ??
              fiscalYear['business_unit_id']?.toString();

      if (fiscalYearId == null || fiscalYearId.isEmpty) {
        errorMessage.value = 'Fiscal year ID not found.';
        return;
      }

      final response = await _repository.getTrialBalance(
        orgId: resolvedOrgId,
        businessUnitId: fiscalYearBusinessUnitId?.isNotEmpty == true
            ? fiscalYearBusinessUnitId!
            : businessUnit.value,
        dateFrom: _apiDate(dateFromController.text),
        dateTo: _apiDate(dateToController.text),
        fiscalYearId: fiscalYearId,
        level: _levelParameter(reportLevel.value),
      );
      dynamic payload = response;
      try {
        if (response != null && response.data != null) payload = response.data;
      } catch (_) {}
      if (payload is String) payload = jsonDecode(payload);

      List<dynamic>? items;
      if (payload is List) {
        items = payload;
      } else if (payload is Map) {
        final data = payload['data'];
        if (data is List) {
          items = data;
        } else if (data is Map) {
          items = data['records'] as List? ??
              data['trial_balance'] as List? ??
              data['items'] as List?;
        } else {
          items = payload['records'] as List? ??
              payload['trial_balance'] as List? ??
              payload['items'] as List?;
        }
      }

      if (items == null) {
        errorMessage.value = 'Unexpected trial balance response.';
        return;
      }

      records.assignAll(items
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList());

      dynamic totalsSource;
      if (payload is Map) {
        totalsSource = payload['totals'] ??
            payload['summary'] ??
            payload['total'] ??
            payload;
      }
      if (totalsSource is Map) {
        final debitValue = totalsSource['total_debits'] ??
            totalsSource['total_debit'] ??
            totalsSource['debits'];
        final creditValue = totalsSource['total_credits'] ??
            totalsSource['total_credit'] ??
            totalsSource['credits'];
        final differenceValue =
            totalsSource['difference'] ?? totalsSource['diff'];
        if (debitValue != null || creditValue != null) {
          totalDebits.value = _number(debitValue);
          totalCredits.value = _number(creditValue);
          difference.value = differenceValue != null
              ? _number(differenceValue)
              : totalDebits.value - totalCredits.value;
        } else {
          _calculateTotals();
        }
      } else {
        _calculateTotals();
      }
    } catch (error) {
      errorMessage.value = 'Unable to load trial balance: $error';
    } finally {
      isLoading.value = false;
    }
  }

  void _calculateTotals() {
    var debits = 0.0;
    var credits = 0.0;
    for (final record in records) {
      debits += _number(record['opening_debit']) + _number(record['debit']);
      credits += _number(record['opening_credit']) + _number(record['credit']);
    }
    totalDebits.value = debits;
    totalCredits.value = credits;
    difference.value = debits - credits;
  }

  @override
  void onClose() {
    dateFromController.dispose();
    dateToController.dispose();
    super.onClose();
  }
}
