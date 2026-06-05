import 'package:flutter/material.dart';
import '../../data/models/notification_item.dart';
import '../../data/services/notification_service.dart';

class NotificationsViewModel extends ChangeNotifier {
  final NotificationService service;

  List<NotificationItem> items = [];
  bool loading = false;

  NotificationsViewModel(this.service) {
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    loading = true;
    notifyListeners();
    items = await service.fetchNotifications();
    loading = false;
    notifyListeners();
  }

  Future<void> markRead(NotificationItem item) async {
    final success = await service.markRead(item.id);
    if (success) {
      items = items.map((current) {
        return current.id == item.id
            ? NotificationItem(
                id: current.id,
                title: current.title,
                body: current.body,
                receivedAt: current.receivedAt,
                read: true,
                category: current.category,
              )
            : current;
      }).toList();
      notifyListeners();
    }
  }
}
