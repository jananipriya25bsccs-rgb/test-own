/// Rubric scores, stars, stickers, and encouraging teacher feedback.
class TeacherReview {
  const TeacherReview({
    required this.teacherName,
    required this.starRating,
    required this.creativityScore,
    required this.vocabularyScore,
    required this.spellingScore,
    required this.flowScore,
    required this.stickers,
    required this.comment,
    required this.nextChallenge,
    required this.reviewedAt,
  });

  final String teacherName;
  final int starRating;
  final int creativityScore;
  final int vocabularyScore;
  final int spellingScore;
  final int flowScore;
  final List<String> stickers;
  final String comment;
  final String nextChallenge;
  final DateTime reviewedAt;

  double get averageRubricScore =>
      (creativityScore + vocabularyScore + spellingScore + flowScore) / 4.0;

  TeacherReview copyWith({
    String? teacherName,
    int? starRating,
    int? creativityScore,
    int? vocabularyScore,
    int? spellingScore,
    int? flowScore,
    List<String>? stickers,
    String? comment,
    String? nextChallenge,
    DateTime? reviewedAt,
  }) {
    return TeacherReview(
      teacherName: teacherName ?? this.teacherName,
      starRating: (starRating ?? this.starRating).clamp(1, 5),
      creativityScore: (creativityScore ?? this.creativityScore).clamp(1, 5),
      vocabularyScore: (vocabularyScore ?? this.vocabularyScore).clamp(1, 5),
      spellingScore: (spellingScore ?? this.spellingScore).clamp(1, 5),
      flowScore: (flowScore ?? this.flowScore).clamp(1, 5),
      stickers: List<String>.unmodifiable(stickers ?? this.stickers),
      comment: comment ?? this.comment,
      nextChallenge: nextChallenge ?? this.nextChallenge,
      reviewedAt: reviewedAt ?? this.reviewedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'teacherName': teacherName,
      'starRating': starRating,
      'creativityScore': creativityScore,
      'vocabularyScore': vocabularyScore,
      'spellingScore': spellingScore,
      'flowScore': flowScore,
      'stickers': stickers,
      'comment': comment,
      'nextChallenge': nextChallenge,
      'reviewedAt': reviewedAt.toIso8601String(),
    };
  }

  factory TeacherReview.fromJson(Map<String, dynamic> json) {
    final rawStickers = json['stickers'];
    return TeacherReview(
      teacherName: json['teacherName'] as String? ?? 'Teacher',
      starRating: ((json['starRating'] as num?)?.toInt() ?? 5).clamp(1, 5),
      creativityScore:
          ((json['creativityScore'] as num?)?.toInt() ?? 5).clamp(1, 5),
      vocabularyScore:
          ((json['vocabularyScore'] as num?)?.toInt() ?? 5).clamp(1, 5),
      spellingScore:
          ((json['spellingScore'] as num?)?.toInt() ?? 5).clamp(1, 5),
      flowScore: ((json['flowScore'] as num?)?.toInt() ?? 5).clamp(1, 5),
      stickers: rawStickers is List
          ? List<String>.unmodifiable(rawStickers.whereType<String>())
          : const <String>[],
      comment: json['comment'] as String? ?? '',
      nextChallenge: json['nextChallenge'] as String? ?? '',
      reviewedAt: (json['reviewedAt'] is String
              ? DateTime.tryParse(json['reviewedAt'] as String)
              : null) ??
          DateTime.now(),
    );
  }
}
