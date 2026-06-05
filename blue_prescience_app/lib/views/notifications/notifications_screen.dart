import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/notifications/notifications_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<NotificationsViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Notifications'),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: vm.items.length,
              itemBuilder: (context, index) {
                final item = vm.items[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: Icon(item.read ? Icons.notifications : Icons.notifications_active),
                    title: Text(item.title),
                    subtitle: Text(item.body),
                    trailing: Text(item.category),
                    onTap: () => vm.markRead(item),
                  ),
                );
              },
            ),
    );
  }
}
