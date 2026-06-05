import 'package:flutter/material.dart';
import '../../data/models/remedial_action.dart';
import '../../data/services/remedial_service.dart';

class RemedialViewModel extends ChangeNotifier {
  final RemedialService service;

  List<RemedialAction> actions = [];
  bool loading = false;

  RemedialViewModel(this.service) {
    loadActions();
  }

  Future<void> loadActions() async {
    loading = true;
    notifyListeners();
    actions = await service.fetchActions();
    loading = false;
    notifyListeners();
  }

  Future<void> updateStatus(String id, String status) async {
    final success = await service.updateActionStatus(id, status);
    if (success) {
      actions = actions.map((action) {
        if (action.id == id) {
          return RemedialAction(
            id: action.id,
            title: action.title,
            department: action.department,
            assignedTo: action.assignedTo,
            status: status,
            progress: action.progress,
            dueDate: action.dueDate,
          );
        }
        return action;
      }).toList();
      notifyListeners();
    }
  }
}
