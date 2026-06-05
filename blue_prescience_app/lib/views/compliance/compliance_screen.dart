import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/compliance/compliance_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class ComplianceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ComplianceViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Compliance'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Audit Readiness', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 8),
            LinearProgressIndicator(value: vm.readinessPercent / 100),
            SizedBox(height: 8),
            Text('${vm.readinessPercent.toStringAsFixed(1)}% ready'),
            SizedBox(height: 24),
            Text('Open Issues', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 8),
            Text('${vm.openIssues} pending issues'),
            SizedBox(height: 16),
            Text('Resolved Issues', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 8),
            Text('${vm.resolvedIssues} resolved issues'),
          ],
        ),
      ),
    );
  }
}
