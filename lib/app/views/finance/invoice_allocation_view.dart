import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_theme.dart';

class InvoiceAllocationView extends StatelessWidget {
  const InvoiceAllocationView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
              child: Row(
                children: [
                  IconButton(
                      onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Invoice\nAllocation',
                            style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 17,
                                fontWeight: FontWeight.w700)),
                        Text('ALB-2026-000001',
                            style: TextStyle(
                                color: theme.textLightGray, fontSize: 11)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: theme.successColor,
                        foregroundColor: Colors.white),
                    child: const Text('Save Allocation'),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text('Invoice Allocation',
                      style: TextStyle(
                          color: theme.textDefault,
                          fontSize: 20,
                          fontWeight: FontWeight.w700)),
                  Text('Open invoices can be allocated to advances',
                      style: TextStyle(color: theme.textLightGray)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      border: Border.all(color: theme.borderLightGray),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _twoFields(theme, 'Allocation Batch No',
                            'ALB-2026-000001', 'Business Unit', 'main'),
                        const SizedBox(height: 10),
                        _twoFields(theme, 'Account Type', 'Customer',
                            'Customer Name', '-- Select --'),
                        const SizedBox(height: 10),
                        _selectField(theme, 'Currency', 'SAR - Saudi Riyal'),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text('Filters',
                              style: TextStyle(
                                  color: theme.textDefault,
                                  fontWeight: FontWeight.w600)),
                        ),
                        Wrap(
                          spacing: 12,
                          children: [
                            _checkbox(theme, 'Unpaid Only'),
                            _checkbox(theme, 'Partially Allocated'),
                            _checkbox(theme, 'Overdue Only'),
                            _checkbox(theme, 'Credit Notes'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _twoFields(theme, 'Allocation Date', '17/12/2026',
                            'Status', 'Draft'),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(42),
                            backgroundColor: theme.primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Load Data'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                          child: _summaryCard(theme, 'Total Invoice', '0.00')),
                      const SizedBox(width: 8),
                      Expanded(child: _summaryCard(theme, 'Allocated', '0.00')),
                      const SizedBox(width: 8),
                      Expanded(child: _summaryCard(theme, 'Pending', '0.00')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _sectionCard(theme, 'Debits – open invoices',
                      'Select invoices or click a row to set the target invoice.'),
                  const SizedBox(height: 12),
                  _sectionCard(theme, 'Target Invoice (debit)',
                      'Invoice Amount: 0.00  |  Open Balance: 0.00'),
                  const SizedBox(height: 12),
                  _sectionCard(theme, 'Credits – advance payments',
                      'Customer receipt advances and posted sales returns.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _twoFields(CustomTheme theme, String leftLabel, String leftValue,
      String rightLabel, String rightValue) {
    return Row(
      children: [
        Expanded(child: _selectField(theme, leftLabel, leftValue)),
        const SizedBox(width: 10),
        Expanded(child: _selectField(theme, rightLabel, rightValue)),
      ],
    );
  }

  Widget _selectField(CustomTheme theme, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 5),
        TextField(
          controller: TextEditingController(text: value),
          decoration: _decoration(theme),
        ),
      ],
    );
  }

  Widget _checkbox(CustomTheme theme, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
            width: 18,
            height: 18,
            child: Checkbox(value: false, onChanged: null)),
        const SizedBox(width: 3),
        Text(label),
      ],
    );
  }

  Widget _summaryCard(CustomTheme theme, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        border: Border.all(color: theme.borderLightGray),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: theme.textLightGray)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _sectionCard(CustomTheme theme, String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        border: Border.all(color: theme.borderLightGray),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: theme.textDefault,
                  fontSize: 15,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: theme.textLightGray)),
        ],
      ),
    );
  }

  InputDecoration _decoration(CustomTheme theme) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.borderLightGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.primaryColor),
      ),
    );
  }
}
