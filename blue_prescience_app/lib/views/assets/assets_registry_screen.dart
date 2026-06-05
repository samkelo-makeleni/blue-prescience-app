import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/assets/assets_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class AssetsRegistryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AssetsViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Assets & Liabilities'),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: vm.assets.length,
              itemBuilder: (context, index) {
                final item = vm.assets[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: Icon(item.isLiability ? Icons.warning : Icons.account_balance),
                    title: Text(item.name),
                    subtitle: Text('${item.category} • ${item.recordedAt.toLocal()}'),
                    trailing: Text('\$${item.value.toStringAsFixed(2)}'),
                  ),
                );
              },
            ),
    );
  }
}
