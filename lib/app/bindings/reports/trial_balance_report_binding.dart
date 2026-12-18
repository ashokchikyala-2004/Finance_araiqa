import 'package:get/get.dart';

import '../../controllers/reports/trial_balance_report_controller.dart';

class TrialBalanceReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrialBalanceReportController>(
      () => TrialBalanceReportController(),
    );
  }
}
