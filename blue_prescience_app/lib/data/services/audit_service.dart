import 'api_service.dart';

class AuditService {
  final ApiService api;

  AuditService(this.api);

  Future<List<dynamic>> getQueries() async {
    final response = await api.get('/audit/queries');
    if (response is Map<String, dynamic> && response['ok'] == true) {
      return List<dynamic>.from(response['data'] ?? []);
    }
    return [];
  }
}
