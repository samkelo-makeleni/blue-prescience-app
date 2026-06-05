import 'api_service.dart';
import '../models/remedial_action.dart';

class RemedialService {
  final ApiService api;

  RemedialService(this.api);

  Future<List<RemedialAction>> fetchActions() async {
    final response = await api.get('/remedial-actions');
    if (response['ok'] == true) {
      return (response['data'] as List)
          .map((item) => RemedialAction.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<bool> updateActionStatus(String id, String status) async {
    final response = await api.post('/remedial-actions/update', {'id': id, 'status': status});
    return response['ok'] == true;
  }
}
