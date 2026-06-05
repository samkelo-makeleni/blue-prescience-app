class FinancialReport {
  final String id;
  final double income;
  final double expenditure;
  final DateTime period;

  FinancialReport({
    required this.id,
    required this.income,
    required this.expenditure,
    required this.period,
  });

  factory FinancialReport.fromJson(Map<String, dynamic> json) {
    return FinancialReport(
      id: json['id'] as String,
      income: (json['income'] as num).toDouble(),
      expenditure: (json['expenditure'] as num).toDouble(),
      period: DateTime.parse(json['period'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'income': income,
      'expenditure': expenditure,
      'period': period.toIso8601String(),
    };
  }
}
