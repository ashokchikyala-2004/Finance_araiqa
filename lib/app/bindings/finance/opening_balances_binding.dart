import 'package:get/get.dart';
import '../../controllers/finance/opening_balances_controller.dart';

class OpeningBalancesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OpeningBalancesController>(
      () => OpeningBalancesController(),
    );
  }
}
