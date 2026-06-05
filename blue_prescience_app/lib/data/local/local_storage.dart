import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  static Future<LocalStorage> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorage(prefs);
  }

  Future<void> setAuthToken(String token) async => _prefs.setString('auth_token', token);
  String? getAuthToken() => _prefs.getString('auth_token');

  Future<void> clear() async => _prefs.clear();
}

// Lightweight in-memory fallback for scaffolding / sync provider setup.
class LocalStorageFake extends LocalStorage {
  static final LocalStorageFake instance = LocalStorageFake._internal();
  final Map<String, Object> _store = {};

  LocalStorageFake._internal() : super(_FakePrefs());

  @override
  Future<void> setAuthToken(String token) async => _store['auth_token'] = token;

  @override
  String? getAuthToken() => _store['auth_token'] as String?;

  @override
  Future<void> clear() async => _store.clear();
}

class _FakePrefs implements SharedPreferences {
  @override
  // Implement only methods used by LocalStorage; leave others unimplemented for scaffold.
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
