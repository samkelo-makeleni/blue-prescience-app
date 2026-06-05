class AuthService {
  Future<bool> signIn(String username, String password) async {
    await Future.delayed(Duration(milliseconds: 300));
    return username == 'demo' && password == 'demo';
  }
}
