import 'dart:convert';

import 'package:get/get.dart';
import 'package:my_new_app/app/helpers/secure_store.dart';
import 'package:my_new_app/app/models/reports/general_ledger_entry_model.dart';
import 'package:my_new_app/app/repositories/reports/general_ledger_report_repository.dart';

class GeneralLedgerReportController extends GetxController {
  final businessUnit = 'main'.obs;
  final accountFilter = 'All Accounts'.obs;
  final fromDate = ''.obs;
  final toDate = ''.obs;
  final entries = <GeneralLedgerEntryModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final periodNetChange = 0.0.obs;

  final GeneralLedgerReportRepository _repository =
      GeneralLedgerReportRepository();

  @override
  void onInit() {
    super.onInit();
    fetchGeneralLedger();
  }

  static const businessUnits = ['main', 'administration', 'operations'];
  static const accountFilters = [
    'All Accounts',
    'Assets',
    'Liabilities',
    'Income',
    'Expenses',
  ];

  Future<void> fetchGeneralLedger() async {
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
      final organization = loginDetails['organization'];
      final user = loginDetails['user'];
      final orgId = organization is Map
          ? organization['id']?.toString()
          : user is Map
              ? (user['organization_id'] ?? user['scope_value'])?.toString()
              : null;

      if (orgId == null || orgId.isEmpty) {
        errorMessage.value = 'Organization not found.';
        return;
      }

      final response = await _repository.getGeneralLedger(orgId: orgId);
      dynamic payload = response;
      try {
        if (response != null && response.data != null) payload = response.data;
      } catch (_) {}
      if (payload is String) payload = jsonDecode(payload);

      if (payload is Map && payload['data'] is List) {
        entries.assignAll(
          (payload['data'] as List).whereType<Map>().map((item) =>
              GeneralLedgerEntryModel.fromJson(
                  Map<String, dynamic>.from(item))),
        );
        final netChange = payload['period_net_change'];
        periodNetChange.value = netChange is num
            ? netChange.toDouble()
            : double.tryParse('$netChange') ?? 0;
      } else {
        errorMessage.value = 'Unexpected general ledger response.';
      }
    } catch (error) {
      errorMessage.value = 'Unable to load general ledger: $error';
    } finally {
      isLoading.value = false;
    }
  }
}
