import 'package:my_new_app/app/services/api_service.dart';
import 'package:my_new_app/app/services/endpoints.dart';

class ChartOfAccountsRepository {
  Future<dynamic> getChartOfAccounts(String businessUnitId) {
    return ApiService.get(
      '${EndPoints.apigetChartOfAccounts}/$businessUnitId',
    );
  }
}
