import 'package:get/get.dart';

import '../../controllers/reports/budget_vs_actual_controller.dart';

class BudgetVsActualBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BudgetVsActualController>(() => BudgetVsActualController());
  }
}
