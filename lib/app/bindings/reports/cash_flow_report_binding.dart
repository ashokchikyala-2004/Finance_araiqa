import 'package:get/get.dart';

import '../../controllers/reports/cash_flow_report_controller.dart';

class CashFlowReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CashFlowReportController>(() => CashFlowReportController());
  }
}
