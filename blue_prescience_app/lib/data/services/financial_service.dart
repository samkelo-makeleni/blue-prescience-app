import 'api_service.dart';

class FinancialService {
  final ApiService api;

  FinancialService(this.api);

  Future<List<dynamic>> fetchReports() async {
    final response = await api.get('/financial-reports');
    if (response is Map<String, dynamic> && response['ok'] == true) {
      return List<dynamic>.from(response['data'] ?? []);
    }
    return [];
  }
}
