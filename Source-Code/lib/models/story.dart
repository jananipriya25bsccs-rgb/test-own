import 'family_reaction.dart';
import 'story_page.dart';
import 'teacher_review.dart';

/// Lifecycle status for a child's [Story].
enum StoryStatus {
  draft,
  completed,
  submitted,
  reviewed;

  String get label {
    switch (this) {
      case StoryStatus.draft:
        return 'Draft';
      case StoryStatus.completed:
        return 'Finished';
      case StoryStatus.submitted:
        return 'With Teacher';
      case StoryStatus.reviewed:
        return 'Reviewed';
    }
  }

  static StoryStatus fromName(String? raw) {
    return StoryStatus.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => StoryStatus.draft,
    );
  }
}

/// Core multi-page story model persisted under `tiny_authors_stories_v1`.
class Story {
  const Story({
    required this.id,
    required this.userId,
    required this.title,
    required this.authorName,
    this.promptId,
    required this.coverIllustrationId,
    required this.coverColorHex,
    required this.pages,
    required this.status,
    required this.isFavorite,
    required this.usedPowerWords,
    required this.familyReactions,
    this.teacherReview,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String userId;
  final String title;
  final String authorName;
  final String? promptId;
  final String coverIllustrationId;
  final String coverColorHex;
  final List<StoryPage> pages;
  final StoryStatus status;
  final bool isFavorite;
  final List<String> usedPowerWords;
  final List<FamilyReaction> familyReactions;
  final TeacherReview? teacherReview;
  final DateTime createdAt;
  final DateTime updatedAt;

  int get totalWordCount =>
      pages.fold<int>(0, (sum, page) => sum + page.wordCount);

  String get previewText {
    for (final page in pages) {
      final trimmed = page.text.trim();
      if (trimmed.isNotEmpty) {
        return trimmed;
      }
    }
    return 'Tap to start writing your adventure!';
  }

  Story copyWith({
    String? id,
    String? userId,
    String? title,
    String? authorName,
    String? promptId,
    bool clearPromptId = false,
    String? coverIllustrationId,
    String? coverColorHex,
    List<StoryPage>? pages,
    StoryStatus? status,
    bool? isFavorite,
    List<String>? usedPowerWords,
    List<FamilyReaction>? familyReactions,
    TeacherReview? teacherReview,
    bool clearTeacherReview = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Story(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      authorName: authorName ?? this.authorName,
      promptId: clearPromptId ? null : (promptId ?? this.promptId),
      coverIllustrationId: coverIllustrationId ?? this.coverIllustrationId,
      coverColorHex: coverColorHex ?? this.coverColorHex,
      pages: List<StoryPage>.unmodifiable(pages ?? this.pages),
      status: status ?? this.status,
      isFavorite: isFavorite ?? this.isFavorite,
      usedPowerWords:
          List<String>.unmodifiable(usedPowerWords ?? this.usedPowerWords),
      familyReactions:
          List<FamilyReaction>.unmodifiable(familyReactions ?? this.familyReactions),
      teacherReview:
          clearTeacherReview ? null : (teacherReview ?? this.teacherReview),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'title': title,
      'authorName': authorName,
      'promptId': promptId,
      'coverIllustrationId': coverIllustrationId,
      'coverColorHex': coverColorHex,
      'pages': pages.map((page) => page.toJson()).toList(),
      'status': status.name,
      'isFavorite': isFavorite,
      'usedPowerWords': usedPowerWords,
      'familyReactions':
          familyReactions.map((reaction) => reaction.toJson()).toList(),
      'teacherReview': teacherReview?.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Story.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    final rawPages = json['pages'];
    final rawPowerWords = json['usedPowerWords'];
    final rawReactions = json['familyReactions'];
    final rawReview = json['teacherReview'];

    return Story(
      id: json['id'] as String? ?? 'story-1',
      userId: json['userId'] as String? ?? 'local-author-1',
      title: (json['title'] as String?)?.trim().isNotEmpty == true
          ? (json['title'] as String).trim()
          : 'Untitled Story',
      authorName: (json['authorName'] as String?)?.trim().isNotEmpty == true
          ? (json['authorName'] as String).trim()
          : 'Young Author',
      promptId: json['promptId'] as String?,
      coverIllustrationId:
          json['coverIllustrationId'] as String? ?? 'forest_castle',
      coverColorHex: json['coverColorHex'] as String? ?? '#FF8A3D',
      pages: rawPages is List
          ? List<StoryPage>.unmodifiable(
              rawPages
                  .whereType<Map<String, dynamic>>()
                  .map(StoryPage.fromJson),
            )
          : const <StoryPage>[],
      status: StoryStatus.fromName(json['status'] as String?),
      isFavorite: json['isFavorite'] as bool? ?? false,
      usedPowerWords: rawPowerWords is List
          ? List<String>.unmodifiable(rawPowerWords.whereType<String>())
          : const <String>[],
      familyReactions: rawReactions is List
          ? List<FamilyReaction>.unmodifiable(
              rawReactions
                  .whereType<Map<String, dynamic>>()
                  .map(FamilyReaction.fromJson),
            )
          : const <FamilyReaction>[],
      teacherReview: rawReview is Map<String, dynamic>
          ? TeacherReview.fromJson(rawReview)
          : null,
      createdAt: (json['createdAt'] is String
              ? DateTime.tryParse(json['createdAt'] as String)
              : null) ??
          now,
      updatedAt: (json['updatedAt'] is String
              ? DateTime.tryParse(json['updatedAt'] as String)
              : null) ??
          now,
    );
  }
}
