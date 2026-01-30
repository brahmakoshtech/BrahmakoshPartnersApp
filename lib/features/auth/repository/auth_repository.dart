import 'package:brahmakoshpartners/core/network/api_service.dart';
import 'package:brahmakoshpartners/core/services/current_user.dart';
import 'package:brahmakoshpartners/core/services/tokens.dart';
import 'package:dio/dio.dart';

class AuthRepository extends ApiService {
  loginWithEmail({required String email, required String password}) async {
    try {
      final payload = {
        "email": email,
        "password": password,
        "clientId": "CLI-KBHUMT",
      };

      final Response response = await apiClient.dio.post(
        "/api/mobile/user/login",
        data: payload,
      );
      final token = response.data['data']['token'];
      final user = response.data['data']['user'];

      await CurrentUser().save(user);
      await Tokens.save(token);
    } on DioException catch (e) {
      throw e.error as Exception;
    }
  }
}
