import 'package:flutter/material.dart';
import '../../data/models/benchmark_comparison.dart';
import '../../data/services/variance_service.dart';

class VarianceViewModel extends ChangeNotifier {
  final VarianceService service;

  List<BenchmarkComparison> benchmarks = [];
  bool loading = false;

  VarianceViewModel(this.service) {
    loadBenchmarks();
  }

  Future<void> loadBenchmarks() async {
    loading = true;
    notifyListeners();
    benchmarks = await service.fetchBenchmarks();
    loading = false;
    notifyListeners();
  }
}
