import 'package:get/get.dart';

import '../controllers/dashboard/accounts_payable_controller.dart';
import '../controllers/dashboard/accounts_receivable_controller.dart';
import '../controllers/dashboard/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<AccountsPayableController>(
      () => AccountsPayableController(),
    );
    Get.lazyPut<AccountsReceivableController>(
      () => AccountsReceivableController(),
    );
  }
}
