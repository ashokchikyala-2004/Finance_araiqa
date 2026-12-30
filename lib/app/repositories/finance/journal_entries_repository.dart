import 'package:my_new_app/app/services/api_service.dart';
import 'package:my_new_app/app/services/endpoints.dart';

class JournalEntriesRepository {
  Future<dynamic> getJournalEntries() {
    return ApiService.get(
      EndPoints.apigetjournalEntries,
      queryParameters: {
        'org_id': 'b793c538-3488-4cc8-8dec-980145d040ab',
        'business_unit_id': 'd2c9180a-719e-499c-ad16-9f132db5219b',
        'fiscal_year_id': 'eab07b04-4913-4ed6-a25e-94f660545133',
        'exclude_draft_petty_cash': true,
        'limit': 10000,
        'offset': 0,
      },
    );
  }

  Future<dynamic> getJournalEntry(String id) {
    return ApiService.get('finance/journal-entries/$id');
  }

  Future<dynamic> deleteJournalEntry(String id) {
    return ApiService.delete('finance/journal-entries/$id');
  }
}
