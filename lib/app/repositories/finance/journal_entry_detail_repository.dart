import 'package:my_new_app/app/services/api_service.dart';

class JournalEntryDetailRepository {
  Future<dynamic> getJournalEntry(String id) {
    return ApiService.get('finance/journal-entries/$id');
  }
}
