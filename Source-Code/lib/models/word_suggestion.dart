/// Categories for descriptive Word Sparks vocabulary chips.
enum WordCategory {
  feelings,
  actions,
  sounds,
  setting,
  describing;

  String get label {
    switch (this) {
      case WordCategory.feelings:
        return 'Feelings';
      case WordCategory.actions:
        return 'Action Verbs';
      case WordCategory.sounds:
        return 'Sounds';
      case WordCategory.setting:
        return 'Magic & Setting';
      case WordCategory.describing:
        return 'Describing Words';
    }
  }

  static WordCategory fromName(String? raw) {
    return WordCategory.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => WordCategory.describing,
    );
  }
}

/// Suggestion kinds covering descriptive words, synonyms, and gentle checks.
enum WordSuggestionKind {
  descriptiveWord,
  synonym,
  spelling,
  capitalization,
  grammar,
  punctuation,
  repeatedWord,
  spacing;

  static WordSuggestionKind fromName(String? raw) {
    return WordSuggestionKind.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => WordSuggestionKind.descriptiveWord,
    );
  }
}

/// Unified suggestion model for Word Sparks and Gentle Check hints.
class WordSuggestion {
  const WordSuggestion({
    required this.id,
    required this.word,
    required this.category,
    this.plainWord,
    required this.examplePhrase,
    required this.kind,
    this.originalText,
    this.suggestedText,
    this.friendlyMessage,
    this.pageIndex,
    this.startOffset,
    this.endOffset,
    this.isDismissed = false,
  });

  final String id;
  final String word;
  final WordCategory category;
  final String? plainWord;
  final String examplePhrase;
  final WordSuggestionKind kind;
  final String? originalText;
  final String? suggestedText;
  final String? friendlyMessage;
  final int? pageIndex;
  final int? startOffset;
  final int? endOffset;
  final bool isDismissed;

  WordSuggestion copyWith({
    String? id,
    String? word,
    WordCategory? category,
    String? plainWord,
    String? examplePhrase,
    WordSuggestionKind? kind,
    String? originalText,
    String? suggestedText,
    String? friendlyMessage,
    int? pageIndex,
    int? startOffset,
    int? endOffset,
    bool? isDismissed,
  }) {
    return WordSuggestion(
      id: id ?? this.id,
      word: word ?? this.word,
      category: category ?? this.category,
      plainWord: plainWord ?? this.plainWord,
      examplePhrase: examplePhrase ?? this.examplePhrase,
      kind: kind ?? this.kind,
      originalText: originalText ?? this.originalText,
      suggestedText: suggestedText ?? this.suggestedText,
      friendlyMessage: friendlyMessage ?? this.friendlyMessage,
      pageIndex: pageIndex ?? this.pageIndex,
      startOffset: startOffset ?? this.startOffset,
      endOffset: endOffset ?? this.endOffset,
      isDismissed: isDismissed ?? this.isDismissed,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'word': word,
      'category': category.name,
      'plainWord': plainWord,
      'examplePhrase': examplePhrase,
      'kind': kind.name,
      'originalText': originalText,
      'suggestedText': suggestedText,
      'friendlyMessage': friendlyMessage,
      'pageIndex': pageIndex,
      'startOffset': startOffset,
      'endOffset': endOffset,
      'isDismissed': isDismissed,
    };
  }

  factory WordSuggestion.fromJson(Map<String, dynamic> json) {
    return WordSuggestion(
      id: json['id'] as String? ?? 'word-1',
      word: json['word'] as String? ?? '',
      category: WordCategory.fromName(json['category'] as String?),
      plainWord: json['plainWord'] as String?,
      examplePhrase: json['examplePhrase'] as String? ?? '',
      kind: WordSuggestionKind.fromName(json['kind'] as String?),
      originalText: json['originalText'] as String?,
      suggestedText: json['suggestedText'] as String?,
      friendlyMessage: json['friendlyMessage'] as String?,
      pageIndex: (json['pageIndex'] as num?)?.toInt(),
      startOffset: (json['startOffset'] as num?)?.toInt(),
      endOffset: (json['endOffset'] as num?)?.toInt(),
      isDismissed: json['isDismissed'] as bool? ?? false,
    );
  }
}
