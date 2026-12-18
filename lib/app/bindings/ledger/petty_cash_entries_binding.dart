import 'package:get/get.dart';

import '../../controllers/ledger/petty_cash_entries_controller.dart';

class PettyCashEntriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PettyCashEntriesController>(
      () => PettyCashEntriesController(),
    );
  }
}
