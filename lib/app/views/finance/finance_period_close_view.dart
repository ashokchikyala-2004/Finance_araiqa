import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/app_theme.dart';

class FinancePeriodCloseView extends StatelessWidget {
  const FinancePeriodCloseView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 10),
              child: Row(
                children: [
                  IconButton(
                      onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Finance Period\nClose',
                            style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 19,
                                fontWeight: FontWeight.w700)),
                        Text('Year Closing · FY 2026',
                            style: TextStyle(
                                color: theme.textLightGray, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.calendar_today_outlined),
                  const SizedBox(width: 8),
                  const Icon(Icons.notifications_none),
                ],
              ),
            ),
            const Divider(height: 1),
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
                            Text('Year Closing',
                                style: TextStyle(
                                    color: theme.textDefault,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700)),
                            Text(
                                'Review balances & close selected financial year.',
                                style: TextStyle(color: theme.textLightGray)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14)),
                        child: const Text('Close Year'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      border: Border.all(color: theme.borderLightGray),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: _periodField(
                                    theme, 'Closing Year', 'FY 2026')),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Unposted Voucher',
                                      style: TextStyle(
                                          color: theme.textLightGray,
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Container(
                                    height: 48,
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFE7F8E9),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: const Text('No',
                                        style: TextStyle(
                                            fontWeight: FontWeight.w700)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Text('Retained Earning',
                                style: TextStyle(
                                    color: theme.textLightGray,
                                    fontWeight: FontWeight.w600)),
                            const Spacer(),
                            Text('25,750.00 USD',
                                style: TextStyle(
                                    color: theme.primaryColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _periodField(CustomTheme theme, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: theme.textLightGray, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: value),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFBDBDBD))),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFF9E9E9E))),
          ),
        ),
      ],
    );
  }
}
