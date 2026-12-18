
import 'package:get/get.dart';

import '../controllers/finance_splash_controller.dart';

class FinanceSplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<FinanceSplashController>(
      FinanceSplashController(),
    );
  }
}
