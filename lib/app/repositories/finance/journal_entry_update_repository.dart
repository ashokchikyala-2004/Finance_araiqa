import 'package:my_new_app/app/services/api_service.dart';

class JournalEntryUpdateRepository {
  Future<dynamic> updateJournalEntry(
    String id,
    Map<String, dynamic> body,
  ) {
    return ApiService.put('finance/journal-entries/$id', body);
  }
}
