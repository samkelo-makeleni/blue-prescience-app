import 'package:flutter/material.dart';

class ComplianceViewModel extends ChangeNotifier {
  double readinessPercent = 72.0;
  int openIssues = 8;
  int resolvedIssues = 14;

  ComplianceViewModel() {
    loadComplianceStatus();
  }

  void loadComplianceStatus() {
    readinessPercent = 72.0;
    openIssues = 8;
    resolvedIssues = 14;
    notifyListeners();
  }

  void markIssueResolved() {
    if (openIssues > 0) {
      openIssues -= 1;
      resolvedIssues += 1;
      readinessPercent = (readinessPercent + 2).clamp(0, 100);
      notifyListeners();
    }
  }
}
