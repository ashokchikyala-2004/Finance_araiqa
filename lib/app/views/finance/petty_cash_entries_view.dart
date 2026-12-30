import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ledger/petty_cash_entries_controller.dart';
import '../../models/finance/petty_cash_entry_model.dart';
import '../../theme/app_theme.dart';

class PettyCashEntriesView extends GetView<PettyCashEntriesController> {
  const PettyCashEntriesView({super.key});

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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Petty Cash Entry',
                                style: TextStyle(
                                    color: theme.textDefault,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700)),
                            Text('Record and manage petty cash expenses',
                                style: TextStyle(color: theme.textLightGray)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: () => _openPettyForm(context, theme),
                        icon: const Icon(Icons.add, size: 17),
                        label: const Text('New Entry'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _floatCard(theme),
                  const SizedBox(height: 20),
                  Text('Recent Petty Cash Vouchers',
                      style: TextStyle(
                          color: theme.textDefault,
                          fontSize: 17,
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
                        'No petty cash entries found.',
                        style: TextStyle(color: theme.textLightGray),
                      );
                    }
                    return Column(
                      children: [
                        for (final entry in controller.entries)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _voucherCard(theme, entry),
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
                Text('Petty Cash Entry',
                    style: TextStyle(
                        color: theme.textDefault,
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
                Text('scalewala · main',
                    style: TextStyle(color: theme.textLightGray)),
              ],
            ),
          ),
          const Text('FY 2026'),
          const SizedBox(width: 8),
          const Icon(Icons.notifications_none),
        ],
      ),
    );
  }

  Widget _floatCard(CustomTheme theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('AS1012 · Main Petty Cash Float',
              style: TextStyle(
                  color: theme.textLightBlue, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          const Text('2,160.00 USD',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
          const Divider(),
          Row(children: [
            const Expanded(child: Text('Float Limit: 2,500.00 USD')),
            Text('86% available',
                style: TextStyle(
                    color: theme.textGreen, fontWeight: FontWeight.w700)),
          ]),
        ],
      ),
    );
  }

  Widget _voucherCard(CustomTheme theme, PettyCashEntryModel entry) {
    final title = entry.description.isNotEmpty
        ? entry.description
        : entry.entryType.isNotEmpty
            ? entry.entryType
            : 'Petty Cash';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.voucherNo.isNotEmpty ? entry.voucherNo : '-',
                    style: TextStyle(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(title,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w700)),
                if (entry.transactionDate.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(_formatDate(entry.transactionDate),
                      style:
                          TextStyle(color: theme.textLightGray, fontSize: 12)),
                ],
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${entry.totalAmount.toStringAsFixed(2)} USD',
                style: const TextStyle(
                    color: Colors.red, fontWeight: FontWeight.w700),
              ),
              if (entry.status.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(entry.status,
                    style: TextStyle(color: theme.textLightGray, fontSize: 12)),
              ],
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

  void _openPettyForm(BuildContext context, CustomTheme theme) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        var lineCount = 1;
        return Dialog(
          backgroundColor: AppColors.background,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: StatefulBuilder(
              builder: (dialogContext, setState) => SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(children: [
                      const Expanded(
                        child: Text(
                          'New Petty Cash Entry',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ]),
                    const Text(
                      'Balanced entries only',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 14),
                    Row(children: [
                      Expanded(
                        child: _field(
                          theme,
                          'Date',
                          '22/12/2026',
                          suffixIcon: Icons.calendar_today_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _field(theme, 'Reference', 'Auto-generated'),
                      ),
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(
                        child: _field(
                          theme,
                          'Business Unit',
                          'main',
                          suffixIcon: Icons.keyboard_arrow_down,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _field(
                          theme,
                          'Branch',
                          'main road',
                          suffixIcon: Icons.keyboard_arrow_down,
                        ),
                      ),
                    ]),
                    const SizedBox(height: 12),
                    _field(
                      theme,
                      'Status',
                      'Draft',
                      suffixIcon: Icons.keyboard_arrow_down,
                    ),
                    const SizedBox(height: 12),
                    _field(
                      theme,
                      'Description',
                      'Entry description',
                      maxLines: 3,
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Entry Lines',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    for (var i = 0; i < lineCount; i++) ...[
                      _entryLine(
                        theme,
                        onDelete: lineCount > 1
                            ? () => setState(() => lineCount--)
                            : () {},
                      ),
                      if (i != lineCount - 1) const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => setState(() => lineCount++),
                        icon: const Icon(Icons.add),
                        label: const Text('Add Line'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Expanded(
                          child: Text(
                            'Totals  Debit: 0.00  Credit: 0.00  0.00',
                            style: TextStyle(
                                fontFamily: 'monospace',
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: const Text('Save Entry'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _entryLine(CustomTheme theme, {required VoidCallback onDelete}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'Search account...',
                    suffixIcon: const Icon(Icons.keyboard_arrow_down, size: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: theme.borderLightGray),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _field(theme, 'Narration', ''),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: _field(theme, 'Debit', '0')),
            const SizedBox(width: 8),
            Expanded(child: _field(theme, 'Credit', '0')),
          ]),
        ],
      ),
    );
  }

  Widget _field(
    CustomTheme theme,
    String label,
    String hint, {
    IconData? suffixIcon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 5),
        TextField(
          maxLines: maxLines,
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
