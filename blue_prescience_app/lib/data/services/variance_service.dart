import 'api_service.dart';
import '../models/benchmark_comparison.dart';

class VarianceService {
  final ApiService api;

  VarianceService(this.api);

  Future<List<BenchmarkComparison>> fetchBenchmarks() async {
    final response = await api.get('/variance/benchmarks');
    if (response['ok'] == true) {
      return (response['data'] as List)
          .map((item) => BenchmarkComparison.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return [];
  }
}
