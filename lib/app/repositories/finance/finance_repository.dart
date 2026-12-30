import 'package:my_new_app/app/services/api_service.dart';
import 'package:my_new_app/app/services/endpoints.dart';

class FinannceRepository {
  Future<dynamic> getPettycashentries() async {
    return await ApiService.get(EndPoints.apigetpettyCashEntries);
  }

  Future<dynamic> getopeningbalance() async {
    return await ApiService.get(EndPoints.apigetopeniningbalance);
  }
}
