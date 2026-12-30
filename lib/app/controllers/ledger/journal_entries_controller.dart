import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:my_new_app/app/models/finance/journal_entry_model.dart';
import 'package:my_new_app/app/repositories/finance/chart_of_accounts_repository.dart';
import 'package:my_new_app/app/repositories/finance/journal_entries_list_repository.dart';
import 'package:my_new_app/app/repositories/finance/journal_entry_detail_repository.dart';
import 'package:my_new_app/app/repositories/finance/journal_entry_create_repository.dart';
import 'package:my_new_app/app/repositories/finance/journal_entry_post_repository.dart';
import 'package:my_new_app/app/repositories/finance/journal_entry_update_repository.dart';
import 'package:my_new_app/app/repositories/finance/journal_entries_repository.dart';

class JournalEntriesController extends GetxController {
  final reference = ''.obs;
  final selectedBusinessUnit = 'main'.obs;
  final selectedBranch = 'main road'.obs;
  final entries = <JournalEntryModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final Rxn<Map<String, dynamic>> selectedJournal = Rxn<Map<String, dynamic>>();
  final chartOfAccounts = <Map<String, dynamic>>[].obs;

  final JournalEntriesListRepository _listRepository =
      JournalEntriesListRepository();
  final JournalEntryDetailRepository _detailRepository =
      JournalEntryDetailRepository();
  final JournalEntryUpdateRepository _updateRepository =
      JournalEntryUpdateRepository();
  final JournalEntryPostRepository _postRepository =
      JournalEntryPostRepository();
  final JournalEntryCreateRepository _createRepository =
      JournalEntryCreateRepository();
  final ChartOfAccountsRepository _chartRepository =
      ChartOfAccountsRepository();
  final JournalEntriesRepository _entriesRepository =
      JournalEntriesRepository();

  @override
  void onInit() {
    super.onInit();
    fetchJournalEntries();
  }

  Future<void> fetchJournalEntries() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await _listRepository.getJournalEntries();
      dynamic payload = response;
      try {
        if (response != null && response.data != null) {
          payload = response.data;
        }
      } catch (_) {}
      if (payload is String) {
        payload = jsonDecode(payload);
      }

      final data = payload is Map ? payload['data'] : payload;
      if (data is List) {
        entries.assignAll(
          data
              .whereType<Map>()
              .map((item) =>
                  JournalEntryModel.fromJson(Map<String, dynamic>.from(item)))
              .toList(),
        );
      } else {
        errorMessage.value = 'Unexpected response from the server.';
      }
    } catch (_) {
      errorMessage.value = 'Unable to load journal entries.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<Map<String, dynamic>?> fetchJournalEntry(String id) async {
    try {
      final response = await _detailRepository.getJournalEntry(id);
      dynamic payload = response;
      try {
        if (response != null && response.data != null) {
          payload = response.data;
        }
      } catch (_) {}
      if (payload is String) payload = jsonDecode(payload);
      if (payload is Map) {
        final detail = Map<String, dynamic>.from(payload);
        selectedJournal.value = detail;
        return detail;
      }
    } catch (_) {}
    selectedJournal.value = null;
    return null;
  }

  Future<({bool success, String message})> createJournalEntry(
      Map<String, dynamic> body) async {
    try {
      final response = await _createRepository.createJournalEntry(body);
      if (response == null) {
        return (success: false, message: 'Unable to save journal entry.');
      }
      final statusCode = response.statusCode as int?;
      if (statusCode != null && statusCode >= 400) {
        return (
          success: false,
          message:
              _responseMessage(response.data) ?? 'Unable to save journal entry.'
        );
      }
      await fetchJournalEntries();
      return (success: true, message: 'Journal entry saved successfully.');
    } catch (error) {
      return (
        success: false,
        message: error is DioException
            ? (_dioMessage(error) ?? 'Unable to save journal entry.')
            : 'Unable to save journal entry.'
      );
    }
  }

  Future<({bool success, String message})> updateJournalEntry(
      String id, Map<String, dynamic> body) async {
    try {
      final response = await _updateRepository.updateJournalEntry(id, body);
      if (response == null) {
        return (success: false, message: 'Unable to update journal entry.');
      }
      final statusCode = response.statusCode as int?;
      if (statusCode != null && statusCode >= 400) {
        return (
          success: false,
          message: _responseMessage(response.data) ??
              'Unable to update journal entry.'
        );
      }
      await fetchJournalEntries();
      final lines =
          body['lines'] is List ? body['lines'] as List : const <dynamic>[];
      double debitTotal = 0;
      double creditTotal = 0;
      for (final line in lines) {
        if (line is Map) {
          debitTotal += (double.tryParse(line['debit']?.toString() ?? '') ?? 0);
          creditTotal +=
              (double.tryParse(line['credit']?.toString() ?? '') ?? 0);
        }
      }
      final total = debitTotal >= creditTotal ? debitTotal : creditTotal;
      final index = entries.indexWhere((entry) => entry.id == id);
      if (index >= 0) {
        entries[index] = entries[index].copyWith(
          description: body['description']?.toString(),
          referenceNo: body['reference_no']?.toString(),
          status: body['status']?.toString(),
          amount: total.toStringAsFixed(4),
        );
      }
      return (success: true, message: 'Journal entry updated successfully.');
    } catch (error) {
      return (
        success: false,
        message: error is DioException
            ? (_dioMessage(error) ?? 'Unable to update journal entry.')
            : 'Unable to update journal entry.'
      );
    }
  }

  String? _dioMessage(DioException error) {
    return _responseMessage(error.response?.data) ??
        error.message ??
        error.error?.toString();
  }

  String? _responseMessage(dynamic data) {
    if (data is String && data.trim().isNotEmpty) return data.trim();
    if (data is Map) {
      for (final key in ['message', 'error', 'detail']) {
        final value = data[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
    }
    return null;
  }

  Future<bool> postJournalEntry(String id) async {
    try {
      final response = await _postRepository.postJournalEntry(id);
      if (response == null) return false;
      await fetchJournalEntries();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<({bool success, String message})> deleteJournalEntry(String id) async {
    try {
      final response = await _entriesRepository.deleteJournalEntry(id);
      if (response == null) {
        return (success: false, message: 'Unable to delete journal entry.');
      }
      final statusCode = response.statusCode as int?;
      if (statusCode != null && statusCode >= 400) {
        return (
          success: false,
          message: _responseMessage(response.data) ??
              'Unable to delete journal entry.'
        );
      }
      entries.removeWhere((entry) => entry.id == id);
      await fetchJournalEntries();
      return (success: true, message: 'Journal entry deleted successfully.');
    } catch (error) {
      return (
        success: false,
        message: error is DioException
            ? (_dioMessage(error) ?? 'Unable to delete journal entry.')
            : 'Unable to delete journal entry.'
      );
    }
  }

  Future<void> fetchChartOfAccounts(String businessUnitId) async {
    try {
      final response =
          await _chartRepository.getChartOfAccounts(businessUnitId);
      dynamic payload = response;
      try {
        if (response != null && response.data != null) {
          payload = response.data;
        }
      } catch (_) {}
      if (payload is String) payload = jsonDecode(payload);
      if (payload is List) {
        chartOfAccounts.assignAll(
          payload
              .whereType<Map>()
              .map((item) => Map<String, dynamic>.from(item))
              .toList(),
        );
      }
    } catch (_) {
      chartOfAccounts.clear();
    }
  }
}
