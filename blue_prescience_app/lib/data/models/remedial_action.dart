class RemedialAction {
  final String id;
  final String title;
  final String department;
  final String assignedTo;
  final String status;
  final int progress;
  final DateTime dueDate;

  RemedialAction({
    required this.id,
    required this.title,
    required this.department,
    required this.assignedTo,
    required this.status,
    required this.progress,
    required this.dueDate,
  });

  factory RemedialAction.fromJson(Map<String, dynamic> json) {
    return RemedialAction(
      id: json['id'] as String,
      title: json['title'] as String,
      department: json['department'] as String,
      assignedTo: json['assignedTo'] as String,
      status: json['status'] as String,
      progress: json['progress'] as int,
      dueDate: DateTime.parse(json['dueDate'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'department': department,
      'assignedTo': assignedTo,
      'status': status,
      'progress': progress,
      'dueDate': dueDate.toIso8601String(),
    };
  }
}
