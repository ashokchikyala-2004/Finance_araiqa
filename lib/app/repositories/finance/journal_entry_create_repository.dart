import 'package:my_new_app/app/services/api_service.dart';

class JournalEntryCreateRepository {
  Future<dynamic> createJournalEntry(Map<String, dynamic> body) {
    return ApiService.post('finance/journal-entries', body);
  }
}
