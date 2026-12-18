import 'package:get/get.dart';

import '../../controllers/reports/profitability_analysis_controller.dart';

class ProfitabilityAnalysisBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfitabilityAnalysisController>(
      () => ProfitabilityAnalysisController(),
    );
  }
}
