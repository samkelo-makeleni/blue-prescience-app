import '../repositories/api_repository.dart';
import '../local/local_storage.dart';

class AuthRepository {
  final ApiRepository api;
  final LocalStorage local;

  AuthRepository(this.api, this.local);

  Future<bool> signIn(String username, String password) async {
    final res = await api.post('/auth/signin', {'username': username, 'password': password});
    final token = res != null && res['token'] != null ? res['token'] as String : null;
    if (token != null) {
      await local.setAuthToken(token);
      return true;
    }
    return false;
  }

  String? getToken() => local.getAuthToken();
}
