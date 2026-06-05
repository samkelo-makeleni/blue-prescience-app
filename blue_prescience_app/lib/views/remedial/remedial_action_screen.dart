import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/remedial/remedial_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class RemedialActionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<RemedialViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Remedial Actions'),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: vm.actions.length,
              itemBuilder: (context, index) {
                final action = vm.actions[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(action.title),
                    subtitle: Text('${action.department} • ${action.assignedTo}'),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${action.progress}%'),
                        Text(action.status),
                      ],
                    ),
                    onTap: () {
                      final nextStatus = action.status == 'Open'
                          ? 'In Progress'
                          : action.status == 'In Progress'
                              ? 'Resolved'
                              : 'Resolved';
                      vm.updateStatus(action.id, nextStatus);
                    },
                  ),
                );
              },
            ),
    );
  }
}
