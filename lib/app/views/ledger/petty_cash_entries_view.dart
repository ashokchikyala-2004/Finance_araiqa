import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ledger/petty_cash_entries_controller.dart';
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
                  _voucherCard(theme),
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

  Widget _voucherCard(CustomTheme theme) {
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
                Text('PC-2026-0081',
                    style: TextStyle(
                        color: theme.primaryColor,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                const Text('Courier & Stationery',
                    style:
                        TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const Text('-120.00 USD',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  void _openPettyForm(BuildContext context, CustomTheme theme) {
    showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [
                  const Expanded(
                      child: Text('New Petty Cash Entry',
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
                  Expanded(child: _field(theme, 'Reference', 'Auto-generated')),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: _field(theme, 'Business Unit', 'main')),
                  const SizedBox(width: 10),
                  Expanded(child: _field(theme, 'Branch', 'main road')),
                ]),
                const SizedBox(height: 12),
                _field(theme, 'Status', 'Draft'),
                const SizedBox(height: 12),
                _field(theme, 'Description', 'Entry description'),
                const SizedBox(height: 12),
                _field(theme, 'Search Account', 'Search Account...'),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(child: _field(theme, 'Search Supplier', '')),
                  const SizedBox(width: 8),
                  Expanded(
                      child: _field(theme, 'Account', 'Select account first')),
                ]),
                const SizedBox(height: 8),
                _field(theme, 'Narration', ''),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(child: _field(theme, 'Debit', '0')),
                  const SizedBox(width: 8),
                  Expanded(child: _field(theme, 'Credit', '0')),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  const Expanded(
                      child: Text('Totals  Debit: 0.00  Credit: 0.00')),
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
