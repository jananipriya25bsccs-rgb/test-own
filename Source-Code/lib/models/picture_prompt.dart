/// Illustrated picture prompt that helps children spark a story idea.
class PicturePrompt {
  const PicturePrompt({
    required this.id,
    required this.title,
    required this.category,
    required this.ageGroup,
    required this.illustrationId,
    required this.starterSentence,
    required this.guidingQuestions,
    required this.recommendedWordIds,
    required this.accentColorHex,
  });

  final String id;
  final String title;
  final String category;
  final String ageGroup;
  final String illustrationId;
  final String starterSentence;
  final List<String> guidingQuestions;
  final List<String> recommendedWordIds;
  final String accentColorHex;

  PicturePrompt copyWith({
    String? id,
    String? title,
    String? category,
    String? ageGroup,
    String? illustrationId,
    String? starterSentence,
    List<String>? guidingQuestions,
    List<String>? recommendedWordIds,
    String? accentColorHex,
  }) {
    return PicturePrompt(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      ageGroup: ageGroup ?? this.ageGroup,
      illustrationId: illustrationId ?? this.illustrationId,
      starterSentence: starterSentence ?? this.starterSentence,
      guidingQuestions:
          List<String>.unmodifiable(guidingQuestions ?? this.guidingQuestions),
      recommendedWordIds: List<String>.unmodifiable(
        recommendedWordIds ?? this.recommendedWordIds,
      ),
      accentColorHex: accentColorHex ?? this.accentColorHex,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'category': category,
      'ageGroup': ageGroup,
      'illustrationId': illustrationId,
      'starterSentence': starterSentence,
      'guidingQuestions': guidingQuestions,
      'recommendedWordIds': recommendedWordIds,
      'accentColorHex': accentColorHex,
    };
  }

  factory PicturePrompt.fromJson(Map<String, dynamic> json) {
    final rawQuestions = json['guidingQuestions'];
    final rawWords = json['recommendedWordIds'];

    return PicturePrompt(
      id: json['id'] as String? ?? 'prompt-1',
      title: json['title'] as String? ?? 'Story Idea',
      category: json['category'] as String? ?? 'Adventure',
      ageGroup: json['ageGroup'] as String? ?? '6-8',
      illustrationId: json['illustrationId'] as String? ?? 'forest_castle',
      starterSentence: json['starterSentence'] as String? ?? '',
      guidingQuestions: rawQuestions is List
          ? List<String>.unmodifiable(rawQuestions.whereType<String>())
          : const <String>[],
      recommendedWordIds: rawWords is List
          ? List<String>.unmodifiable(rawWords.whereType<String>())
          : const <String>[],
      accentColorHex: json['accentColorHex'] as String? ?? '#FF8A3D',
    );
  }
}
