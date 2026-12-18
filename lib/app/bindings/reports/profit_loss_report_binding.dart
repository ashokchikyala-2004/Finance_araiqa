import 'package:get/get.dart';

import '../../controllers/reports/profit_loss_report_controller.dart';

class ProfitLossReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfitLossReportController>(() => ProfitLossReportController());
  }
}
