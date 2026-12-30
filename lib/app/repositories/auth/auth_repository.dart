import '../../services/api_service.dart';
import '../../services/endpoints.dart';

class AuthRepository {
  Future<dynamic> postLogin(requestBody) async {
    return await ApiService.post(EndPoints.apipostlogin, requestBody,
        requireAuthToken: false);
  }
}
