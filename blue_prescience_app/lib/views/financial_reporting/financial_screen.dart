import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/financial/financial_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class FinancialScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<FinancialViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Financial Reporting'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: vm.loading
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: vm.reports.length,
                itemBuilder: (context, index) {
                  final report = vm.reports[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text('Period: ${report.period.month}/${report.period.year}'),
                      subtitle: Text(
                          'Income: ₦${report.income.toStringAsFixed(2)}\nExpenditure: ₦${report.expenditure.toStringAsFixed(2)}'),
                      trailing: Text('Variance: ₦${(report.income - report.expenditure).toStringAsFixed(2)}'),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
