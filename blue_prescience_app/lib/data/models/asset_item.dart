class AssetItem {
  final String id;
  final String name;
  final String category;
  final double value;
  final bool isLiability;
  final DateTime recordedAt;

  AssetItem({
    required this.id,
    required this.name,
    required this.category,
    required this.value,
    required this.isLiability,
    required this.recordedAt,
  });

  factory AssetItem.fromJson(Map<String, dynamic> json) {
    return AssetItem(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      value: (json['value'] as num).toDouble(),
      isLiability: json['isLiability'] as bool,
      recordedAt: DateTime.parse(json['recordedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'value': value,
      'isLiability': isLiability,
      'recordedAt': recordedAt.toIso8601String(),
    };
  }
}
