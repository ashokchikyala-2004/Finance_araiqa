import 'package:get/get.dart';

import '../../controllers/reports/general_ledger_report_controller.dart';

class GeneralLedgerReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GeneralLedgerReportController>(
      () => GeneralLedgerReportController(),
    );
  }
}
