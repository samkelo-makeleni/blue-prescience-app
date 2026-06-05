class AuditQuery {
  final String id;
  final String title;
  final String severity;
  final String status; // Open, In Progress, Resolved
  final DateTime deadline;

  AuditQuery({
    required this.id,
    required this.title,
    required this.severity,
    required this.status,
    required this.deadline,
  });

  factory AuditQuery.fromJson(Map<String, dynamic> json) {
    return AuditQuery(
      id: json['id'] as String,
      title: json['title'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
      deadline: DateTime.parse(json['deadline'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'severity': severity,
      'status': status,
      'deadline': deadline.toIso8601String(),
    };
  }
}
