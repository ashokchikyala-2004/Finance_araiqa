import 'package:get/get.dart';

class AccountsReceivableController extends GetxController {
  final selectedReceivableTab = 0.obs;

  void updateReceivableTab(int index) {
    if (index >= 0 && index < 3) {
      selectedReceivableTab.value = index;
    }
  }
}
