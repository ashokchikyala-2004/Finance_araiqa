import 'package:get/get.dart';

import '../../controllers/reports/tax_summary_report_controller.dart';

class TaxSummaryReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaxSummaryReportController>(
      () => TaxSummaryReportController(),
    );
  }
}
