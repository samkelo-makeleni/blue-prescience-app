import 'dart:async';
import '../../models/financial_health.dart';

class ApiService {
  Future<FinancialHealth> fetchFinancialHealth() async {
    await Future.delayed(Duration(milliseconds: 500));
    return FinancialHealth(score: 78.5, month: '2026-05', notes: 'Sample data');
  }
}
