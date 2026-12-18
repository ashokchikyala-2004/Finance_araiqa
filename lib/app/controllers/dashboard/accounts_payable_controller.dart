import 'package:get/get.dart';

class AccountsPayableController extends GetxController {
  final selectedPayableTab = 0.obs;

  void updatePayableTab(int index) {
    if (index >= 0 && index < 3) {
      selectedPayableTab.value = index;
    }
  }
}
