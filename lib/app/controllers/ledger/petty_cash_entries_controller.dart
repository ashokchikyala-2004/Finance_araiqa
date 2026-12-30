import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:my_new_app/app/models/finance/petty_cash_entry_model.dart';
import 'package:my_new_app/app/repositories/finance/finance_repository.dart';

class PettyCashEntriesController extends GetxController {
  final status = 'Draft'.obs;
  final selectedBusinessUnit = 'main'.obs;
  final selectedBranch = 'main road'.obs;
  final entries = <PettyCashEntryModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final FinannceRepository _repository = FinannceRepository();

  @override
  void onInit() {
    super.onInit();
    fetchPettyCashEntries();
  }

  Future<void> fetchPettyCashEntries() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _repository.getPettycashentries();
      final data = _extractData(response);
      if (data is List) {
        entries.assignAll(
          data
              .whereType<Map>()
              .map((item) =>
                  PettyCashEntryModel.fromJson(Map<String, dynamic>.from(item)))
              .toList(),
        );
      } else {
        errorMessage.value = response == null
            ? 'Unable to load petty cash entries.'
            : 'Unexpected response format: ${response.runtimeType}';
      }
    } catch (error) {
      if (error is DioException) {
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        final serverMessage = responseData is Map
            ? (responseData['message'] ?? responseData['error'])
            : responseData;
        if (statusCode != null) {
          errorMessage.value = 'Unable to load petty cash entries: '
              'HTTP $statusCode${serverMessage == null ? '' : ' - $serverMessage'}';
        } else {
          errorMessage.value = 'Unable to load petty cash entries: '
              '${error.message ?? error.type}';
        }
      } else {
        errorMessage.value = 'Unable to load petty cash entries: $error';
      }
    } finally {
      isLoading.value = false;
    }
  }

  dynamic _extractData(dynamic response) {
    dynamic payload = response;
    if (response != null) {
      try {
        if (response.data != null) payload = response.data;
      } catch (_) {}
    }

    if (payload is String) {
      try {
        payload = jsonDecode(payload);
      } catch (_) {
        return null;
      }
    }

    return _findList(payload);
  }

  dynamic _findList(dynamic value) {
    if (value is List) return value;
    if (value is Map) {
      for (final key in [
        'data',
        'results',
        'items',
        'pettyCashEntries',
        'petty_cash_entries',
      ]) {
        if (value.containsKey(key)) {
          final nested = _findList(value[key]);
          if (nested is List) return nested;
        }
      }
      for (final nestedValue in value.values) {
        final nested = _findList(nestedValue);
        if (nested is List) return nested;
      }
    }
    return value;
  }
}
