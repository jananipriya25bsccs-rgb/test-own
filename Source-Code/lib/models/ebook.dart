import 'story_page.dart';

/// Reading background options for the illustrated E-Book viewer.
enum EBookPaperTheme {
  cream,
  sky,
  bedtime;

  static EBookPaperTheme fromName(String? raw) {
    return EBookPaperTheme.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => EBookPaperTheme.cream,
    );
  }
}

/// Export format recorded when a child previews or downloads an [EBook].
enum EBookExportFormat {
  preview,
  html,
  text;

  static EBookExportFormat fromName(String? raw) {
    return EBookExportFormat.values.firstWhere(
      (value) => value.name == raw,
      orElse: () => EBookExportFormat.preview,
    );
  }
}

/// Compiled illustrated e-book persisted under `tiny_authors_ebooks_v1`.
class EBook {
  const EBook({
    required this.id,
    required this.storyId,
    required this.title,
    required this.authorName,
    required this.coverIllustrationId,
    required this.coverColorHex,
    required this.pages,
    required this.paperTheme,
    required this.fontScale,
    required this.wordCount,
    required this.exportedFormat,
    required this.summary,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String storyId;
  final String title;
  final String authorName;
  final String coverIllustrationId;
  final String coverColorHex;
  final List<StoryPage> pages;
  final EBookPaperTheme paperTheme;
  final double fontScale;
  final int wordCount;
  final EBookExportFormat exportedFormat;
  final String summary;
  final DateTime createdAt;
  final DateTime updatedAt;

  EBook copyWith({
    String? id,
    String? storyId,
    String? title,
    String? authorName,
    String? coverIllustrationId,
    String? coverColorHex,
    List<StoryPage>? pages,
    EBookPaperTheme? paperTheme,
    double? fontScale,
    int? wordCount,
    EBookExportFormat? exportedFormat,
    String? summary,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EBook(
      id: id ?? this.id,
      storyId: storyId ?? this.storyId,
      title: title ?? this.title,
      authorName: authorName ?? this.authorName,
      coverIllustrationId: coverIllustrationId ?? this.coverIllustrationId,
      coverColorHex: coverColorHex ?? this.coverColorHex,
      pages: List<StoryPage>.unmodifiable(pages ?? this.pages),
      paperTheme: paperTheme ?? this.paperTheme,
      fontScale: fontScale ?? this.fontScale,
      wordCount: wordCount ?? this.wordCount,
      exportedFormat: exportedFormat ?? this.exportedFormat,
      summary: summary ?? this.summary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'storyId': storyId,
      'title': title,
      'authorName': authorName,
      'coverIllustrationId': coverIllustrationId,
      'coverColorHex': coverColorHex,
      'pages': pages.map((page) => page.toJson()).toList(),
      'paperTheme': paperTheme.name,
      'fontScale': fontScale,
      'wordCount': wordCount,
      'exportedFormat': exportedFormat.name,
      'summary': summary,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory EBook.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    final rawPages = json['pages'];

    return EBook(
      id: json['id'] as String? ?? 'ebook-1',
      storyId: json['storyId'] as String? ?? 'story-1',
      title: json['title'] as String? ?? 'My E-Book',
      authorName: json['authorName'] as String? ?? 'Young Author',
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
      paperTheme: EBookPaperTheme.fromName(json['paperTheme'] as String?),
      fontScale: ((json['fontScale'] as num?)?.toDouble() ?? 1.0).clamp(0.85, 1.5),
      wordCount: (json['wordCount'] as num?)?.toInt() ?? 0,
      exportedFormat:
          EBookExportFormat.fromName(json['exportedFormat'] as String?),
      summary: json['summary'] as String? ?? '',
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
