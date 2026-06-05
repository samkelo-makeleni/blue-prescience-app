import 'package:flutter/material.dart';

class DashboardViewModel extends ChangeNotifier {
  double financialHealthScore = 0.0;
  double auditReadiness = 0.0;

  void updateScore(double value) {
    financialHealthScore = value;
    notifyListeners();
  }

  void updateAuditReadiness(double value) {
    auditReadiness = value;
    notifyListeners();
  }
}
