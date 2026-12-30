import 'package:my_new_app/app/services/api_service.dart';
import 'package:my_new_app/app/services/endpoints.dart';

class GeneralLedgerReportRepository {
  Future<dynamic> getGeneralLedger({required String orgId}) {
    return ApiService.get(
      EndPoints.apigetGeneralLedger,
      queryParameters: {'org_id': orgId},
    );
  }
}

class TrialBalanceReportRepository {
  Future<dynamic> getFinanceSettings({required String orgId}) {
    return ApiService.get(
      EndPoints.apigetFinanceSettings,
      queryParameters: {'orgId': orgId},
    );
  }

  Future<dynamic> getTrialBalance({
    required String orgId,
    required String businessUnitId,
    required String dateFrom,
    required String dateTo,
    required String fiscalYearId,
    required String level,
  }) {
    return ApiService.get(
      EndPoints.apigetTrialBalance,
      queryParameters: {
        'org_id': orgId,
        'business_unit_id': businessUnitId,
        'date_from': dateFrom,
        'date_to': dateTo,
        'fiscal_year_id': fiscalYearId,
        'level': level,
      },
    );
  }
}
