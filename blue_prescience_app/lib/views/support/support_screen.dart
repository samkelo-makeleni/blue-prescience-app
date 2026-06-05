import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/support/support_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class SupportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<SupportViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Support'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Support Tickets', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: vm.tickets.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(vm.tickets[index]),
                    leading: Icon(Icons.support_agent),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
