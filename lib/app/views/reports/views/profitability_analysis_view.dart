import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/reports/profitability_analysis_controller.dart';
import '../../../theme/app_theme.dart';
import '../../dashboard/dashboard_navigation_bar.dart';
import '../widgets/report_page_header.dart';

class ProfitabilityAnalysisView
    extends GetView<ProfitabilityAnalysisController> {
  const ProfitabilityAnalysisView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const DashboardNavigationBar(),
      body: SafeArea(
        child: Column(
          children: [
            const ReportPageHeader(
              title: 'Profitability Analysis',
              subtitle: 'Sales & Item Margin',
            ),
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
                            Text(
                              'Profitability',
                              style: TextStyle(
                                color: theme.textDefault,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Sales & margin by item · main road',
                              style: TextStyle(color: theme.textLightGray),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: controller.applyFilters,
                        child: const Text('Apply'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bgLight,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: theme.borderLightGray),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Obx(
                                () => _SelectField(
                                  value: controller.businessUnit.value,
                                  items: controller.businessUnits,
                                  onChanged: (value) =>
                                      controller.businessUnit.value = value,
                                  theme: theme,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Obx(
                                () => _SelectField(
                                  value: controller.category.value,
                                  items: controller.categories,
                                  onChanged: (value) =>
                                      controller.category.value = value,
                                  theme: theme,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          onChanged: (value) => controller.search.value = value,
                          decoration: const InputDecoration(
                            hintText: 'Search product...',
                            prefixIcon: Icon(Icons.search),
                          ),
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
}

class _SelectField extends StatelessWidget {
  const _SelectField({
    required this.value,
    required this.items,
    required this.onChanged,
    required this.theme,
  });

  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  final CustomTheme theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.borderLightGray),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: items.contains(value) ? value : items.first,
          isExpanded: true,
          items: items
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (item) {
            if (item != null) onChanged(item);
          },
        ),
      ),
    );
  }
}
