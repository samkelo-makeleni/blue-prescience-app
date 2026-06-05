class NotificationItem {
  final String id;
  final String title;
  final String body;
  final DateTime receivedAt;
  final bool read;
  final String category;

  NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.receivedAt,
    required this.read,
    required this.category,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      receivedAt: DateTime.parse(json['receivedAt'] as String),
      read: json['read'] as bool,
      category: json['category'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'receivedAt': receivedAt.toIso8601String(),
      'read': read,
      'category': category,
    };
  }
}
