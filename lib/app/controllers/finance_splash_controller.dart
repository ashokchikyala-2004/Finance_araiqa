import 'package:get/get.dart';

import '../routes/app_routes.dart';

class FinanceSplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _navigateToLogin();
  }

  Future<void> _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    if (isClosed) return;

    Get.offNamed(Routes.login);
  }
}