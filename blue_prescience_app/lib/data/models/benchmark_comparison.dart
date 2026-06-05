class BenchmarkComparison {
  final String metric;
  final double institutionValue;
  final double benchmarkValue;
  final String trend;

  BenchmarkComparison({
    required this.metric,
    required this.institutionValue,
    required this.benchmarkValue,
    required this.trend,
  });

  factory BenchmarkComparison.fromJson(Map<String, dynamic> json) {
    return BenchmarkComparison(
      metric: json['metric'] as String,
      institutionValue: (json['institutionValue'] as num).toDouble(),
      benchmarkValue: (json['benchmarkValue'] as num).toDouble(),
      trend: json['trend'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'metric': metric,
      'institutionValue': institutionValue,
      'benchmarkValue': benchmarkValue,
      'trend': trend,
    };
  }
}
