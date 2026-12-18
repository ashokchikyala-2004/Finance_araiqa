import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ledger/journal_entries_controller.dart';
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
                      ElevatedButton.icon(
                        onPressed: () => _openJournalForm(context, theme),
                        icon: const Icon(Icons.add, size: 17),
                        label: const Text('New Entry'),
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
                  _journalCard(theme),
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

  Widget _journalCard(CustomTheme theme) {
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
                child: Text('JV-2026-0412',
                    style: TextStyle(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.w700)),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: const Color(0xFFDDF7E2),
                    borderRadius: BorderRadius.circular(20)),
                child: const Text('Posted'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Office Supplies & Utilities',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
          const Divider(),
          const Text('16/12/2026 · main road'),
          const Align(
              alignment: Alignment.centerRight,
              child: Text('500.00 USD',
                  style: TextStyle(fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }

  void _openJournalForm(BuildContext context, CustomTheme theme) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: StatefulBuilder(
            builder: (context, setState) => SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    const Expanded(
                        child: Text('New Journal Entry',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w700))),
                    IconButton(
                        onPressed: Get.back, icon: const Icon(Icons.close)),
                  ]),
                  const Text('Balanced entries only',
                      style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(child: _field(theme, 'Date', '17/12/2026')),
                    const SizedBox(width: 10),
                    Expanded(
                        child: _field(theme, 'Reference', 'Ref / Document')),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(child: _field(theme, 'Business Unit', 'main')),
                    const SizedBox(width: 10),
                    Expanded(child: _field(theme, 'Branch', 'main road')),
                  ]),
                  const SizedBox(height: 12),
                  _field(theme, 'Description', 'Entry description'),
                  const SizedBox(height: 14),
                  Row(children: [
                    const Expanded(
                        child: Text('Entry Lines',
                            style: TextStyle(fontWeight: FontWeight.w700))),
                    OutlinedButton.icon(
                        onPressed: () => setState(() {}),
                        icon: const Icon(Icons.add),
                        label: const Text('Add Line')),
                  ]),
                  const SizedBox(height: 8),
                  _journalLine(theme),
                  const SizedBox(height: 10),
                  _journalLine(theme),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Expanded(
                        child: Text('Totals: Debit: 0.00  Credit: 0.00')),
                    OutlinedButton(
                        onPressed: Get.back, child: const Text('Cancel')),
                    const SizedBox(width: 8),
                    ElevatedButton(
                        onPressed: Get.back, child: const Text('Save Entry')),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _journalLine(CustomTheme theme) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.borderLightGray)),
      child: Column(children: [
        _field(theme, 'Account', '5020 · Office Expense'),
        const SizedBox(height: 8),
        _field(theme, 'Narration', ''),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: _field(theme, 'Debit', '0')),
          const SizedBox(width: 8),
          Expanded(child: _field(theme, 'Credit', '0')),
        ]),
      ]),
    );
  }

  Widget _field(CustomTheme theme, String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 5),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: theme.borderLightGray)),
          ),
        ),
      ],
    );
  }
}
