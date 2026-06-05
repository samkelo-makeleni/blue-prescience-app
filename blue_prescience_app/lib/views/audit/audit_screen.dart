import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/audit/audit_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class AuditScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuditViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Audit Queries'),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: vm.queries.length,
              itemBuilder: (context, index) {
                final query = vm.queries[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(query.title),
                    subtitle: Text('Severity: ${query.severity}\nStatus: ${query.status}'),
                    trailing: Text('${query.deadline.month}/${query.deadline.day}'),
                  ),
                );
              },
            ),
    );
  }
}
