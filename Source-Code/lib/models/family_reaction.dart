/// Cheerful sticker types family members can leave on a shared story.
enum ReactionSticker {
  heart,
  star,
  rocket,
  laugh,
  trophy;

  static ReactionSticker fromName(String? raw) {
    return ReactionSticker.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => ReactionSticker.heart,
    );
  }
}

/// Local reaction note left by a parent, sibling, or grandparent.
class FamilyReaction {
  const FamilyReaction({
    required this.id,
    required this.fromName,
    required this.sticker,
    required this.note,
    required this.createdAt,
  });

  final String id;
  final String fromName;
  final ReactionSticker sticker;
  final String note;
  final DateTime createdAt;

  FamilyReaction copyWith({
    String? id,
    String? fromName,
    ReactionSticker? sticker,
    String? note,
    DateTime? createdAt,
  }) {
    return FamilyReaction(
      id: id ?? this.id,
      fromName: fromName ?? this.fromName,
      sticker: sticker ?? this.sticker,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'fromName': fromName,
      'sticker': sticker.name,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory FamilyReaction.fromJson(Map<String, dynamic> json) {
    return FamilyReaction(
      id: json['id'] as String? ?? 'reaction-1',
      fromName: json['fromName'] as String? ?? 'Family',
      sticker: ReactionSticker.fromName(json['sticker'] as String?),
      note: json['note'] as String? ?? '',
      createdAt: (json['createdAt'] is String
              ? DateTime.tryParse(json['createdAt'] as String)
              : null) ??
          DateTime.now(),
    );
  }
}
