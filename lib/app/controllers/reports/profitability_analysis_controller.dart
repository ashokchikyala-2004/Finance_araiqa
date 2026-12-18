import 'package:get/get.dart';

class ProfitabilityAnalysisController extends GetxController {
  final businessUnit = 'main road'.obs;
  final category = 'All Categories'.obs;
  final search = ''.obs;

  final businessUnits = const ['main road', 'north branch', 'online'];
  final categories = const ['All Categories', 'Retail', 'Services', 'Wholesale'];

  void applyFilters() {
    // Filters are represented by the observable values and can be connected
    // to reporting data when the API/data source is available.
  }
}
