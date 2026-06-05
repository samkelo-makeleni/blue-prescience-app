import 'package:flutter/material.dart';

class SupportViewModel extends ChangeNotifier {
  final List<String> tickets = [];

  SupportViewModel() {
    loadSupportTickets();
  }

  void loadSupportTickets() {
    tickets.clear();
    tickets.addAll([
      'Request audit readiness guidance',
      'Clarify source-document upload process',
      'Follow up on consultant feedback',
    ]);
    notifyListeners();
  }

  void addTicket(String ticket) {
    tickets.add(ticket);
    notifyListeners();
  }
}
