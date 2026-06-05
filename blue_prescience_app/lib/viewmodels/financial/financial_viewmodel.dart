import 'package:flutter/material.dart';
import '../../data/models/financial_report.dart';
import '../../data/repositories/financial_repository.dart';

class FinancialViewModel extends ChangeNotifier {
  final FinancialRepository repository;
  List<FinancialReport> reports = [];
  bool loading = false;

  FinancialViewModel({required this.repository}) {
    loadReports();
  }

  Future<void> loadReports() async {
    loading = true;
    notifyListeners();
    reports = await repository.fetchReports();
    loading = false;
    notifyListeners();
  }
}
