import 'package:get/get.dart';

import '../../controllers/ledger/ledger_workspace_controller.dart';

class LedgerWorkspaceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LedgerWorkspaceController>(() => LedgerWorkspaceController());
  }
}
