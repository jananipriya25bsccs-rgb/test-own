/// Achievement badge awarded to encourage young writers.
class WriterBadge {
  const WriterBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.isUnlocked,
    required this.progressLabel,
  });

  final String id;
  final String title;
  final String description;
  final String iconName;
  final bool isUnlocked;
  final String progressLabel;

  WriterBadge copyWith({
    String? id,
    String? title,
    String? description,
    String? iconName,
    bool? isUnlocked,
    String? progressLabel,
  }) {
    return WriterBadge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      progressLabel: progressLabel ?? this.progressLabel,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'iconName': iconName,
      'isUnlocked': isUnlocked,
      'progressLabel': progressLabel,
    };
  }

  factory WriterBadge.fromJson(Map<String, dynamic> json) {
    return WriterBadge(
      id: json['id'] as String? ?? 'badge-1',
      title: json['title'] as String? ?? 'Badge',
      description: json['description'] as String? ?? '',
      iconName: json['iconName'] as String? ?? 'star',
      isUnlocked: json['isUnlocked'] as bool? ?? false,
      progressLabel: json['progressLabel'] as String? ?? '',
    );
  }
}
