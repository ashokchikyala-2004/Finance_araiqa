import 'package:get/get.dart';

import '../../controllers/ledger/journal_entries_controller.dart';

class JournalEntriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JournalEntriesController>(() => JournalEntriesController());
  }
}
