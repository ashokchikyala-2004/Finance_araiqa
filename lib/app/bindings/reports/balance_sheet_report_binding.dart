import 'package:get/get.dart';

import '../../controllers/reports/balance_sheet_report_controller.dart';

class BalanceSheetReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BalanceSheetReportController>(
      () => BalanceSheetReportController(),
    );
  }
}
