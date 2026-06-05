class SourceDocument {
  final String id;
  final String type; // invoice, receipt, payroll
  final String fileUrl;
  final DateTime uploadedAt;
  final bool reconciled;

  SourceDocument({
    required this.id,
    required this.type,
    required this.fileUrl,
    required this.uploadedAt,
    required this.reconciled,
  });

  factory SourceDocument.fromJson(Map<String, dynamic> json) {
    return SourceDocument(
      id: json['id'] as String,
      type: json['type'] as String,
      fileUrl: json['fileUrl'] as String,
      uploadedAt: DateTime.parse(json['uploadedAt'] as String),
      reconciled: json['reconciled'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'fileUrl': fileUrl,
      'uploadedAt': uploadedAt.toIso8601String(),
      'reconciled': reconciled,
    };
  }
}
