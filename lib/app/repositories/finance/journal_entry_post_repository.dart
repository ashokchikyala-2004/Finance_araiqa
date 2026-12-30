import 'package:my_new_app/app/services/api_service.dart';

class JournalEntryPostRepository {
  Future<dynamic> postJournalEntry(String id) {
    return ApiService.post(
      'finance/journal-entries/$id/post',
      const <String, dynamic>{},
    );
  }
}
