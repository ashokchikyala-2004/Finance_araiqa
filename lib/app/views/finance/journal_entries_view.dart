import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ledger/journal_entries_controller.dart';
import '../../helpers/flutter_toast.dart';
import '../../models/finance/journal_entry_model.dart';
import '../../theme/app_theme.dart';

class JournalEntriesView extends GetView<JournalEntriesController> {
  const JournalEntriesView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _header(theme),
            Divider(height: 1, color: theme.borderLightGray),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Journal Entries',
                                style: TextStyle(
                                    color: theme.textDefault,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700)),
                            Text('Balanced entries only · main',
                                style: TextStyle(color: theme.textLightGray)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => _openJournalForm(context, theme),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 2,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          minimumSize: const Size(118, 44),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add, size: 18),
                            SizedBox(width: 8),
                            Text('New Entry',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text('Recent Journal Entries',
                      style: TextStyle(
                          color: theme.textDefault,
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Obx(() {
                    if (controller.isLoading.value) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    if (controller.errorMessage.value.isNotEmpty) {
                      return Text(
                        controller.errorMessage.value,
                        style: TextStyle(color: theme.errorColor),
                      );
                    }
                    if (controller.entries.isEmpty) {
                      return Text(
                        'No journal entries found.',
                        style: TextStyle(color: theme.textLightGray),
                      );
                    }
                    return Column(
                      children: [
                        for (final entry in controller.entries)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _journalCard(context, theme, entry),
                          ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _buildCreatePayload(
    String dateText,
    String reference,
    String description,
    List<String?> selectedAccountIds,
    List<TextEditingController> debitControllers,
    List<TextEditingController> creditControllers,
    List<TextEditingController> memoControllers,
    Map<String, dynamic>? detail,
  ) {
    String transactionDate = '2026-12-30';
    final parts = dateText.split('/');
    if (parts.length == 3) {
      transactionDate =
          '${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}';
    } else {
      final parsed = DateTime.tryParse(dateText);
      if (parsed != null) {
        transactionDate =
            '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}-${parsed.day.toString().padLeft(2, '0')}';
      }
    }

    final lines = <Map<String, dynamic>>[];
    for (var i = 0; i < selectedAccountIds.length; i++) {
      final accountId = selectedAccountIds[i];
      if (accountId == null || accountId.isEmpty) continue;
      lines.add({
        'account_id': accountId,
        'memo': i < memoControllers.length ? memoControllers[i].text : '',
        'cost_center_id': null,
        'cost_center_allocations': const <dynamic>[],
        'debit': i < debitControllers.length
            ? double.tryParse(debitControllers[i].text) ?? 0
            : 0,
        'credit': i < creditControllers.length
            ? double.tryParse(creditControllers[i].text) ?? 0
            : 0,
        'customer_id': null,
        'supplier_id': null,
      });
    }

    return {
      'transaction_date': transactionDate,
      'description': description,
      'branch_id':
          detail?['branch_id'] ?? 'dff97075-16bc-48de-ba3a-42a186ac2272',
      'org_id': 'b793c538-3488-4cc8-8dec-980145d040ab',
      'reference_no': reference,
      'entry_type': 'Journal Entry',
      'status': 'Draft',
      'created_by': '9ab97cb5-f214-4008-b923-f070706dcf6d',
      'business_unit_id': 'd2c9180a-719e-499c-ad16-9f132db5219b',
      'voucher_type_id': 2,
      'fiscal_year_id': 'eab07b04-4913-4ed6-a25e-94f660545133',
      'lines': lines,
    };
  }

  String? _validateJournalEntry(
    String dateText,
    List<String?> selectedAccountIds,
    List<TextEditingController> debitControllers,
    List<TextEditingController> creditControllers,
  ) {
    final date = _parseEntryDate(dateText);
    if (date == null) return 'Please enter a valid transaction date.';
    if (selectedAccountIds.isEmpty ||
        selectedAccountIds
            .any((accountId) => accountId == null || accountId.isEmpty)) {
      return 'Select an account for every entry line.';
    }

    final uniqueAccountIds = selectedAccountIds.whereType<String>().toSet();
    if (uniqueAccountIds.length != selectedAccountIds.length) {
      return 'The same account cannot be used on multiple lines.';
    }

    var debitTotal = 0.0;
    var creditTotal = 0.0;
    for (var i = 0; i < debitControllers.length; i++) {
      final debit = double.tryParse(debitControllers[i].text) ?? -1;
      final credit = i < creditControllers.length
          ? double.tryParse(creditControllers[i].text) ?? -1
          : -1;
      if (debit < 0 || credit < 0) {
        return 'Debit and credit values must be valid numbers.';
      }
      if (debit > 0 && credit > 0) {
        return 'Use either debit or credit for each entry line.';
      }
      if (debit == 0 && credit == 0) {
        return 'Enter a debit or credit amount for every line.';
      }
      debitTotal += debit;
      creditTotal += credit;
    }
    if ((debitTotal - creditTotal).abs() > 0.001) {
      return 'Total debit and credit must be equal.';
    }
    return null;
  }

  DateTime? _parseEntryDate(String value) {
    final parts = value.contains('/')
        ? value.split('/')
        : value.contains('-')
            ? value.split('-')
            : const <String>[];
    if (parts.length == 3) {
      int year;
      int month;
      int day;
      if (parts[0].length == 4) {
        year = int.tryParse(parts[0]) ?? 0;
        month = int.tryParse(parts[1]) ?? 0;
        day = int.tryParse(parts[2]) ?? 0;
      } else if (parts[2].length == 4) {
        day = int.tryParse(parts[0]) ?? 0;
        month = int.tryParse(parts[1]) ?? 0;
        year = int.tryParse(parts[2]) ?? 0;
      } else {
        day = int.tryParse(parts[0]) ?? 0;
        month = int.tryParse(parts[1]) ?? 0;
        year = 2000 + (int.tryParse(parts[2]) ?? 0);
      }
      if (year > 0 && month >= 1 && month <= 12 && day >= 1) {
        final date = DateTime(year, month, day);
        if (date.year == year && date.month == month && date.day == day) {
          return date;
        }
      }
    }
    return DateTime.tryParse(value);
  }

  Widget _header(CustomTheme theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Journal Entries',
                    style: TextStyle(
                        color: theme.textDefault,
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
                Text('scalewala · main',
                    style: TextStyle(color: theme.textLightGray)),
              ],
            ),
          ),
          const Icon(Icons.calendar_today_outlined),
          const SizedBox(width: 6),
          const Text('FY 2026'),
          const SizedBox(width: 8),
          const Icon(Icons.notifications_none),
        ],
      ),
    );
  }

  Widget _journalCard(
      BuildContext context, CustomTheme theme, JournalEntryModel entry) {
    final isPosted = entry.status.toLowerCase() == 'posted';
    final isDraft = entry.status.toLowerCase() == 'draft';
    final title = entry.description.isNotEmpty
        ? entry.description
        : entry.entryType.isNotEmpty
            ? entry.entryType
            : 'Journal Entry';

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
                child: Text(entry.voucherNo.isNotEmpty ? entry.voucherNo : '-',
                    style: TextStyle(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.w700)),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: isPosted
                        ? const Color(0xFFDDF7E2)
                        : const Color(0xFFFFF1C7),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(entry.status.isNotEmpty ? entry.status : '-'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(title,
              style:
                  const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const Divider(),
          Text('${_formatDate(entry.transactionDate)}'
              '${entry.branchName.isNotEmpty ? ' · ${entry.branchName}' : ''}'),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    if (isDraft)
                      ElevatedButton.icon(
                        onPressed: () =>
                            _openJournalForm(context, theme, entry),
                        style: ElevatedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 5),
                        ),
                        icon: const Icon(Icons.edit_outlined, size: 16),
                        label: const Text('Edit'),
                      )
                    else
                      OutlinedButton.icon(
                        onPressed: () =>
                            _openJournalForm(context, theme, entry),
                        style: OutlinedButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 5),
                        ),
                        icon: const Icon(Icons.visibility_outlined, size: 16),
                        label: const Text('View'),
                      ),
                  ],
                ),
              ),
              Text('${_formatAmount(entry.amount)} USD',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value;
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String _formatAmount(String value) {
    final amount = double.tryParse(value);
    if (amount == null) return value;
    return amount.toStringAsFixed(2);
  }

  Future<void> _openJournalForm(BuildContext context, CustomTheme theme,
      [JournalEntryModel? entry]) async {
    final isEdit = entry != null;
    final detail =
        entry == null ? null : await controller.fetchJournalEntry(entry.id);
    if (!context.mounted) return;
    await controller.fetchChartOfAccounts(
      detail?['business_unit_id']?.toString() ??
          entry?.businessUnitId ??
          'd2c9180a-719e-499c-ad16-9f132db5219b',
    );
    if (!context.mounted) return;
    final transactionDateController = TextEditingController(
      text: entry == null ? '22/12/2026' : _formatDate(entry.transactionDate),
    );
    final referenceController = TextEditingController(
      text: detail?['reference_no']?.toString() ??
          (entry?.referenceNo.isNotEmpty == true ? entry!.referenceNo : ''),
    );
    final descriptionController = TextEditingController(
      text: detail?['description']?.toString() ?? entry?.description ?? '',
    );
    final debitControllers = <TextEditingController>[];
    final creditControllers = <TextEditingController>[];
    final memoControllers = <TextEditingController>[];
    final detailLines =
        detail?['lines'] is List ? detail!['lines'] as List : const <dynamic>[];
    var lineCount = isEdit ? 2 : 2;
    if (detailLines.length > lineCount) lineCount = detailLines.length;
    for (var i = 0; i < lineCount; i++) {
      final line = i < detailLines.length && detailLines[i] is Map
          ? Map<String, dynamic>.from(detailLines[i] as Map)
          : null;
      debitControllers.add(TextEditingController(
        text: line == null
            ? (i == 0 ? _formatAmount(entry?.amount ?? '0') : '0.00')
            : (double.tryParse(line['debit']?.toString() ?? '') ?? 0)
                .toStringAsFixed(2),
      ));
      creditControllers.add(TextEditingController(
        text: line == null
            ? '0.00'
            : (double.tryParse(line['credit']?.toString() ?? '') ?? 0)
                .toStringAsFixed(2),
      ));
      memoControllers.add(TextEditingController(
        text: line?['memo']?.toString() ?? '',
      ));
    }
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        final selectedAccountIds = <String?>[];
        if (detail?['lines'] is List) {
          for (final line in detail!['lines'] as List) {
            if (line is Map) {
              selectedAccountIds.add(line['account_id']?.toString());
            }
          }
        }
        while (selectedAccountIds.length < lineCount) {
          selectedAccountIds.add(null);
        }
        final amount = entry == null ? '0.00' : _formatAmount(entry.amount);
        final dateValue = entry == null
            ? '22/12/2026'
            : _formatDate(detail?['transaction_date']?.toString() ??
                entry.transactionDate);
        final branchValue = entry != null && entry.branchName.isNotEmpty
            ? entry.branchName
            : 'main road';
        return Dialog(
          backgroundColor: AppColors.background,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200, maxHeight: 760),
            child: StatefulBuilder(
              builder: (dialogContext, setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 8, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    isEdit
                                        ? 'Edit Journal Entry'
                                        : 'New Journal Entry',
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700)),
                                const SizedBox(height: 2),
                                const Text('Balanced entries only',
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ),
                          IconButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              icon: const Icon(Icons.close)),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: LayoutBuilder(
                          builder: (layoutContext, constraints) {
                            final wide = constraints.maxWidth >= 600;
                            final fieldRows = wide
                                ? [
                                    Row(children: [
                                      Expanded(
                                          child: _field(
                                              theme, 'Date', dateValue,
                                              controller:
                                                  transactionDateController,
                                              suffixIcon: Icons
                                                  .calendar_today_outlined)),
                                      const SizedBox(width: 12),
                                      Expanded(
                                          child: _field(theme, 'Reference',
                                              'Ref / Document',
                                              controller: referenceController)),
                                    ]),
                                    const SizedBox(height: 12),
                                    Row(children: [
                                      Expanded(
                                          child: _field(
                                              theme, 'Business Unit', 'main',
                                              initialValue: 'main',
                                              suffixIcon:
                                                  Icons.keyboard_arrow_down)),
                                      const SizedBox(width: 12),
                                      Expanded(
                                          child: _field(
                                              theme, 'Branch', branchValue,
                                              initialValue: branchValue,
                                              suffixIcon:
                                                  Icons.keyboard_arrow_down)),
                                    ]),
                                  ]
                                : [
                                    _field(theme, 'Date', dateValue,
                                        controller: transactionDateController,
                                        suffixIcon:
                                            Icons.calendar_today_outlined),
                                    const SizedBox(height: 12),
                                    _field(theme, 'Reference', 'Ref / Document',
                                        controller: referenceController),
                                    const SizedBox(height: 12),
                                    _field(theme, 'Business Unit', 'main',
                                        initialValue: 'main',
                                        suffixIcon: Icons.keyboard_arrow_down),
                                    const SizedBox(height: 12),
                                    _field(theme, 'Branch', branchValue,
                                        initialValue: branchValue,
                                        suffixIcon: Icons.keyboard_arrow_down),
                                  ];

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ...fieldRows,
                                const SizedBox(height: 12),
                                _field(
                                    theme, 'Description', 'Entry description',
                                    controller: descriptionController),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    const Expanded(
                                      child: Text('Entry Lines',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w700)),
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: () => setState(() {
                                        lineCount++;
                                        debitControllers.add(
                                            TextEditingController(
                                                text: '0.00'));
                                        creditControllers.add(
                                            TextEditingController(
                                                text: '0.00'));
                                        memoControllers
                                            .add(TextEditingController());
                                      }),
                                      icon: const Icon(Icons.add, size: 16),
                                      label: const Text('Add Line'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                for (var i = 0; i < lineCount; i++) ...[
                                  wide
                                      ? _journalLineTable(
                                          theme,
                                          index: i,
                                          accounts: controller.chartOfAccounts,
                                          selectedAccountIds:
                                              selectedAccountIds,
                                          selectedAccountId:
                                              selectedAccountIds[i],
                                          onAccountChanged: (accountId) {
                                            setState(() =>
                                                selectedAccountIds[i] =
                                                    accountId);
                                          },
                                          debitController: debitControllers[i],
                                          creditController:
                                              creditControllers[i],
                                          memoController: memoControllers[i],
                                          onAmountChanged: (_) =>
                                              setState(() {}),
                                          initialDebit:
                                              i == 0 ? amount : '0.00',
                                          initialCredit:
                                              i == 1 ? amount : '0.00',
                                          onDelete: lineCount > 1
                                              ? () => setState(() {
                                                    if (i <
                                                        debitControllers
                                                            .length) {
                                                      debitControllers
                                                          .removeAt(i);
                                                      creditControllers
                                                          .removeAt(i);
                                                      memoControllers
                                                          .removeAt(i);
                                                      selectedAccountIds
                                                          .removeAt(i);
                                                      lineCount--;
                                                    }
                                                  })
                                              : null,
                                        )
                                      : _journalLine(
                                          theme,
                                          accounts: controller.chartOfAccounts,
                                          selectedAccountIds:
                                              selectedAccountIds,
                                          selectedAccountId:
                                              selectedAccountIds[i],
                                          onAccountChanged: (accountId) {
                                            setState(() =>
                                                selectedAccountIds[i] =
                                                    accountId);
                                          },
                                          debitController: debitControllers[i],
                                          creditController:
                                              creditControllers[i],
                                          memoController: memoControllers[i],
                                          onAmountChanged: (_) =>
                                              setState(() {}),
                                          initialDebit:
                                              i == 0 ? amount : '0.00',
                                          initialCredit:
                                              i == 1 ? amount : '0.00',
                                          onDelete: lineCount > 1
                                              ? () => setState(() {
                                                    if (i <
                                                        debitControllers
                                                            .length) {
                                                      debitControllers
                                                          .removeAt(i);
                                                      creditControllers
                                                          .removeAt(i);
                                                      memoControllers
                                                          .removeAt(i);
                                                      selectedAccountIds
                                                          .removeAt(i);
                                                      lineCount--;
                                                    }
                                                  })
                                              : null,
                                        ),
                                  if (i != lineCount - 1)
                                    const SizedBox(height: 8),
                                ],
                                const SizedBox(height: 12),
                                _totalsRow(
                                  debitControllers.fold<double>(
                                      0,
                                      (sum, controller) =>
                                          sum +
                                          (double.tryParse(controller.text) ??
                                              0)),
                                  creditControllers.fold<double>(
                                      0,
                                      (sum, controller) =>
                                          sum +
                                          (double.tryParse(controller.text) ??
                                              0)),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                      child: LayoutBuilder(
                        builder: (footerContext, footerConstraints) {
                          final actions = [
                            TextButton(
                                onPressed: () =>
                                    Navigator.of(dialogContext).pop(),
                                style: TextButton.styleFrom(
                                  foregroundColor: theme.textLightGray,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 12),
                                ),
                                child: const Text('Cancel')),
                            if (entry == null)
                              ElevatedButton(
                                onPressed: () async {
                                  final validation = _validateJournalEntry(
                                    transactionDateController.text,
                                    selectedAccountIds,
                                    debitControllers,
                                    creditControllers,
                                  );
                                  if (validation != null) {
                                    errorToast(validation);
                                    return;
                                  }
                                  final result =
                                      await controller.createJournalEntry(
                                    _buildCreatePayload(
                                      transactionDateController.text,
                                      referenceController.text,
                                      descriptionController.text,
                                      selectedAccountIds,
                                      debitControllers,
                                      creditControllers,
                                      memoControllers,
                                      detail,
                                    ),
                                  );
                                  if (!dialogContext.mounted) return;
                                  if (result.success) {
                                    Navigator.of(dialogContext).pop();
                                    successToast(result.message);
                                  } else {
                                    errorToast(result.message);
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.primaryColor,
                                  foregroundColor: Colors.white,
                                  elevation: 1,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 12),
                                  minimumSize: const Size(150, 44),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.save_outlined, size: 18),
                                    SizedBox(width: 8),
                                    Text('Save Entry',
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700)),
                                  ],
                                ),
                              )
                            else if (entry.status.toLowerCase() == 'draft') ...[
                              ElevatedButton.icon(
                                onPressed: () async {
                                  final validation = _validateJournalEntry(
                                    transactionDateController.text,
                                    selectedAccountIds,
                                    debitControllers,
                                    creditControllers,
                                  );
                                  if (validation != null) {
                                    ScaffoldMessenger.of(dialogContext)
                                        .showSnackBar(SnackBar(
                                            content: Text(validation)));
                                    return;
                                  }
                                  final result =
                                      await controller.updateJournalEntry(
                                    entry.id,
                                    _buildUpdatePayload(
                                      entry,
                                      detail,
                                      transactionDateController.text,
                                      referenceController.text,
                                      descriptionController.text,
                                      selectedAccountIds,
                                      debitControllers,
                                      creditControllers,
                                      memoControllers,
                                    ),
                                  );
                                  if (!dialogContext.mounted) return;
                                  if (result.success) {
                                    Navigator.of(dialogContext).pop();
                                    if (context.mounted) {
                                      successToast(result.message);
                                    }
                                  } else {
                                    errorToast(result.message);
                                  }
                                },
                                icon: const Icon(Icons.save_outlined, size: 18),
                                label: const Text('Update'),
                              ),
                              ElevatedButton.icon(
                                onPressed: () async {
                                  final validation = _validateJournalEntry(
                                    transactionDateController.text,
                                    selectedAccountIds,
                                    debitControllers,
                                    creditControllers,
                                  );
                                  if (validation != null) {
                                    ScaffoldMessenger.of(dialogContext)
                                        .showSnackBar(SnackBar(
                                            content: Text(validation)));
                                    return;
                                  }
                                  final success = await controller
                                      .postJournalEntry(entry.id);
                                  if (!dialogContext.mounted) return;
                                  Navigator.of(dialogContext).pop();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text(success
                                          ? 'Journal entry posted.'
                                          : 'Unable to post journal entry.'),
                                    ));
                                  }
                                },
                                icon: const Icon(Icons.save_outlined, size: 18),
                                label: const Text('Post Entry'),
                              ),
                            ],
                          ];
                          if (footerConstraints.maxWidth < 520) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  for (var i = 0; i < actions.length; i++) ...[
                                    if (i > 0) const SizedBox(width: 10),
                                    actions[i],
                                  ],
                                ],
                              ),
                            );
                          }
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              for (var i = 0; i < actions.length; i++) ...[
                                if (i > 0) const SizedBox(width: 6),
                                actions[i],
                              ],
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }

  Map<String, dynamic> _buildUpdatePayload(
    JournalEntryModel entry,
    Map<String, dynamic>? detail,
    String dateText,
    String reference,
    String description,
    List<String?> selectedAccountIds,
    List<TextEditingController> debitControllers,
    List<TextEditingController> creditControllers,
    List<TextEditingController> memoControllers,
  ) {
    String apiDate = entry.transactionDate;
    final parts = dateText.split('/');
    if (parts.length == 3) {
      apiDate =
          '${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}';
    } else {
      final date = DateTime.tryParse(dateText);
      if (date != null) {
        apiDate =
            '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      }
    }

    final detailLines = detail?['lines'];
    final lines = <Map<String, dynamic>>[];
    if (detailLines is List) {
      var lineIndex = 0;
      for (final item in detailLines) {
        if (item is Map) {
          final debit = lineIndex < debitControllers.length
              ? double.tryParse(debitControllers[lineIndex].text) ?? 0
              : double.tryParse(item['debit']?.toString() ?? '') ?? 0;
          final credit = lineIndex < creditControllers.length
              ? double.tryParse(creditControllers[lineIndex].text) ?? 0
              : double.tryParse(item['credit']?.toString() ?? '') ?? 0;
          final memo = lineIndex < memoControllers.length
              ? memoControllers[lineIndex].text
              : item['memo']?.toString() ?? '';
          lines.add({
            'account_id': lineIndex < selectedAccountIds.length &&
                    selectedAccountIds[lineIndex] != null
                ? selectedAccountIds[lineIndex]
                : item['account_id']?.toString(),
            'memo': memo,
            'cost_center_id': item['cost_center_id'],
            'cost_center_allocations': const <dynamic>[],
            'debit': debit,
            'credit': credit,
            'customer_id': item['customer_id'],
            'supplier_id': item['supplier_id'],
          });
        }
        lineIndex++;
      }
      for (var i = detailLines.length; i < debitControllers.length; i++) {
        lines.add({
          'account_id':
              i < selectedAccountIds.length ? selectedAccountIds[i] : null,
          'memo': i < memoControllers.length ? memoControllers[i].text : '',
          'cost_center_id': null,
          'cost_center_allocations': const <dynamic>[],
          'debit': i < debitControllers.length
              ? double.tryParse(debitControllers[i].text) ?? 0
              : 0,
          'credit': i < creditControllers.length
              ? double.tryParse(creditControllers[i].text) ?? 0
              : 0,
          'customer_id': null,
          'supplier_id': null,
        });
      }
    }

    if (lines.isEmpty) {
      final amount =
          double.tryParse(detail?['amount']?.toString() ?? entry.amount) ?? 0;
      lines.addAll([
        {
          'account_id': '9c91adc7-f889-42de-8135-94d729d4b368',
          'memo': description,
          'cost_center_id': null,
          'cost_center_allocations': const <dynamic>[],
          'debit': amount,
          'credit': 0,
          'customer_id': null,
          'supplier_id': null,
        },
        {
          'account_id': 'cc2fd7c6-b0ff-431c-9707-010f7a900dda',
          'memo': description,
          'cost_center_id': null,
          'cost_center_allocations': const <dynamic>[],
          'debit': 0,
          'credit': amount,
          'customer_id': null,
          'supplier_id': null,
        },
      ]);
    }

    return {
      'transaction_date': apiDate,
      'description': description,
      'branch_id': detail?['branch_id']?.toString() ??
          (entry.branchId.isNotEmpty
              ? entry.branchId
              : 'dff97075-16bc-48de-ba3a-42a186ac2272'),
      'org_id': detail?['org_id']?.toString() ??
          (entry.orgId.isNotEmpty
              ? entry.orgId
              : 'b793c538-3488-4cc8-8dec-980145d040ab'),
      'reference_no': reference,
      'entry_type': detail?['entry_type']?.toString() ?? entry.entryType,
      'status': detail?['status']?.toString() ?? entry.status,
      'created_by': detail?['created_by']?.toString() ??
          (entry.createdBy.isNotEmpty
              ? entry.createdBy
              : '9ab97cb5-f214-4008-b923-f070706dcf6d'),
      'business_unit_id': detail?['business_unit_id']?.toString() ??
          (entry.businessUnitId.isNotEmpty
              ? entry.businessUnitId
              : 'd2c9180a-719e-499c-ad16-9f132db5219b'),
      'voucher_type_id': detail?['voucher_type_id'] ?? entry.voucherTypeId ?? 2,
      'fiscal_year_id': detail?['fiscal_year_id']?.toString() ??
          (entry.fiscalYearId.isNotEmpty
              ? entry.fiscalYearId
              : 'eab07b04-4913-4ed6-a25e-94f660545133'),
      'lines': lines,
    };
  }

  Widget _totalsRow(double debitTotal, double creditTotal) {
    final debit = debitTotal.toStringAsFixed(2);
    final credit = creditTotal.toStringAsFixed(2);
    final difference = (debitTotal - creditTotal).toStringAsFixed(2);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border(
          top: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: LayoutBuilder(
        builder: (_, constraints) {
          final totals = Text(
            'Debit: $debit  Credit: $credit  Difference: $difference',
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontWeight: FontWeight.w600,
            ),
          );
          if (constraints.maxWidth < 420) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Totals',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                totals,
              ],
            );
          }
          return Row(
            children: [
              const Text('Totals',
                  style: TextStyle(fontWeight: FontWeight.w700)),
              const Spacer(),
              totals,
            ],
          );
        },
      ),
    );
  }

  Widget _journalLineTable(CustomTheme theme,
      {required int index,
      required List<Map<String, dynamic>> accounts,
      required List<String?> selectedAccountIds,
      required String? selectedAccountId,
      required ValueChanged<String?> onAccountChanged,
      required TextEditingController debitController,
      required TextEditingController creditController,
      required TextEditingController memoController,
      required ValueChanged<String> onAmountChanged,
      required String initialDebit,
      required String initialCredit,
      VoidCallback? onDelete}) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 1120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (index == 0)
              Container(
                width: 1120,
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  border: Border.all(color: theme.borderLightGray),
                ),
                child: const Row(
                  children: [
                    SizedBox(width: 280, child: Text('Account')),
                    SizedBox(width: 190, child: Text('Customer / Supplier')),
                    SizedBox(width: 180, child: Text('Cost Center')),
                    SizedBox(width: 200, child: Text('Narration')),
                    SizedBox(width: 120, child: Text('Debit')),
                    SizedBox(width: 120, child: Text('Credit')),
                    SizedBox(width: 30, child: Text('Action')),
                  ],
                ),
              ),
            Container(
              width: 1120,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: theme.borderLightGray),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 280,
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedAccountId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                        hintText: 'Search account...',
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      items: accounts
                          .where((item) =>
                              item['id']?.toString() == selectedAccountId ||
                              !selectedAccountIds
                                  .where((id) => id != selectedAccountId)
                                  .contains(item['id']?.toString()))
                          .map((item) {
                        final code = item['code']?.toString() ?? '';
                        final name = item['name']?.toString() ?? '';
                        return DropdownMenuItem<String>(
                          value: item['id']?.toString(),
                          child: Text(
                            '$code - $name',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: onAccountChanged,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const SizedBox(
                    width: 180,
                    child: TextField(
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: '-',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const SizedBox(
                    width: 170,
                    child: TextField(
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: 'No cost center',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 190,
                    child: TextField(
                      controller: memoController,
                      decoration: const InputDecoration(
                        isDense: true,
                        hintText: 'Narration',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 110,
                    child: TextField(
                      controller: debitController,
                      textAlign: TextAlign.right,
                      onChanged: onAmountChanged,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 110,
                    child: TextField(
                      controller: creditController,
                      textAlign: TextAlign.right,
                      onChanged: onAmountChanged,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.red, size: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _journalLine(CustomTheme theme,
      {VoidCallback? onDelete,
      required List<Map<String, dynamic>> accounts,
      required List<String?> selectedAccountIds,
      required String? selectedAccountId,
      required ValueChanged<String?> onAccountChanged,
      required TextEditingController debitController,
      required TextEditingController creditController,
      required TextEditingController memoController,
      required ValueChanged<String> onAmountChanged,
      String initialDebit = '0',
      String initialCredit = '0'}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.borderLightGray)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: selectedAccountId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'Search account...',
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: theme.borderLightGray)),
                  ),
                  items: accounts
                      .where((item) =>
                          item['id']?.toString() == selectedAccountId ||
                          !selectedAccountIds
                              .where((id) => id != selectedAccountId)
                              .contains(item['id']?.toString()))
                      .map((item) {
                    final code = item['code']?.toString() ?? '';
                    final name = item['name']?.toString() ?? '';
                    return DropdownMenuItem<String>(
                      value: item['id']?.toString(),
                      child: Text(
                        '$code - $name',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: onAccountChanged,
                ),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _field(theme, 'Narration', '', controller: memoController),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
                child: _field(theme, 'Debit', '0',
                    controller: debitController, onChanged: onAmountChanged)),
            const SizedBox(width: 8),
            Expanded(
                child: _field(theme, 'Credit', '0',
                    controller: creditController, onChanged: onAmountChanged)),
          ]),
        ],
      ),
    );
  }

  Widget _field(CustomTheme theme, String label, String hint,
      {IconData? suffixIcon,
      String? initialValue,
      TextEditingController? controller,
      ValueChanged<String>? onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 5),
        TextField(
          controller: controller ?? TextEditingController(text: initialValue),
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            suffixIcon: suffixIcon == null ? null : Icon(suffixIcon, size: 18),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: theme.borderLightGray)),
          ),
        ),
      ],
    );
  }
}
