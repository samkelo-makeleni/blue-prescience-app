import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/variance/variance_viewmodel.dart';
import '../../shared/components/app_bar_widget.dart';

class VarianceAnalysisScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<VarianceViewModel>(context);

    return Scaffold(
      appBar: const AppBarWidget(title: 'Variance Analysis'),
      body: vm.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: vm.benchmarks.length,
              itemBuilder: (context, index) {
                final benchmark = vm.benchmarks[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(benchmark.metric),
                    subtitle: Text('${benchmark.trend}'),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('School: ${benchmark.institutionValue}%'),
                        Text('Benchmark: ${benchmark.benchmarkValue}%'),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
