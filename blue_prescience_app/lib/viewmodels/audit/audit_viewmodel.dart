import 'package:flutter/material.dart';
import '../../data/models/audit_query.dart';
import '../../data/repositories/audit_repository.dart';

class AuditViewModel extends ChangeNotifier {
  final AuditRepository repository;
  List<AuditQuery> queries = [];
  bool loading = false;

  AuditViewModel({required this.repository}) {
    loadQueries();
  }

  Future<void> loadQueries() async {
    loading = true;
    notifyListeners();
    queries = await repository.fetchQueries();
    loading = false;
    notifyListeners();
  }

  void updateStatus(String id, String status) {
    final index = queries.indexWhere((q) => q.id == id);
    if (index != -1) {
      queries[index] = AuditQuery(
        id: queries[index].id,
        title: queries[index].title,
        severity: queries[index].severity,
        status: status,
        deadline: queries[index].deadline,
      );
      notifyListeners();
    }
    notifyListeners();
  }
}
