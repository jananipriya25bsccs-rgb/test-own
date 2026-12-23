/// A single page inside a multi-page [Story] or [EBook].
class StoryPage {
  const StoryPage({
    required this.id,
    required this.pageNumber,
    required this.text,
    required this.illustrationId,
    this.caption = '',
  });

  final String id;
  final int pageNumber;
  final String text;
  final String illustrationId;
  final String caption;

  int get wordCount {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return 0;
    }
    return trimmed
        .split(RegExp(r'\s+'))
        .where((token) => token.trim().isNotEmpty)
        .length;
  }

  StoryPage copyWith({
    String? id,
    int? pageNumber,
    String? text,
    String? illustrationId,
    String? caption,
  }) {
    return StoryPage(
      id: id ?? this.id,
      pageNumber: pageNumber ?? this.pageNumber,
      text: text ?? this.text,
      illustrationId: illustrationId ?? this.illustrationId,
      caption: caption ?? this.caption,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'pageNumber': pageNumber,
      'text': text,
      'illustrationId': illustrationId,
      'caption': caption,
    };
  }

  factory StoryPage.fromJson(Map<String, dynamic> json) {
    return StoryPage(
      id: json['id'] as String? ?? 'page-1',
      pageNumber: (json['pageNumber'] as num?)?.toInt() ?? 1,
      text: json['text'] as String? ?? '',
      illustrationId: json['illustrationId'] as String? ?? 'forest_castle',
      caption: json['caption'] as String? ?? '',
    );
  }
}
