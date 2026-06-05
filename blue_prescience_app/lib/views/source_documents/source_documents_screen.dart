import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/source_documents/source_documents_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class SourceDocumentsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<SourceDocumentsViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Source Documents'),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: vm.documents.length,
              itemBuilder: (context, index) {
                final document = vm.documents[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(document.type),
                    subtitle: Text('Uploaded ${document.uploadedAt.toLocal()}'),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(document.reconciled ? 'Reconciled' : 'Pending'),
                        if (!document.reconciled)
                          TextButton(
                            onPressed: () => vm.reconcile(document),
                            child: Text('Reconcile'),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
