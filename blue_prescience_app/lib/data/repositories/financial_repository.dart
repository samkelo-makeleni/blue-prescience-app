import '../models/financial_report.dart';
import '../services/financial_service.dart';

class FinancialRepository {
  final FinancialService service;

  FinancialRepository(this.service);

  Future<List<FinancialReport>> fetchReports() async {
    final data = await service.fetchReports();
    return data
        .map((item) => FinancialReport.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }
}
