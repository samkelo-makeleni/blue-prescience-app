import 'api_service.dart';
import '../models/notification_item.dart';

class NotificationService {
  final ApiService api;

  NotificationService(this.api);

  Future<List<NotificationItem>> fetchNotifications() async {
    final response = await api.get('/notifications');
    if (response['ok'] == true) {
      return (response['data'] as List)
          .map((item) => NotificationItem.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<bool> markRead(String id) async {
    final response = await api.post('/notifications/read', {'id': id});
    return response['ok'] == true;
  }
}
