/// Preferred app theme mode stored with the [User] profile.
enum AppThemePreference {
  light,
  dark,
  system;

  static AppThemePreference fromName(String? raw) {
    return AppThemePreference.values.firstWhere(
      (mode) => mode.name == raw,
      orElse: () => AppThemePreference.light,
    );
  }
}

/// Offline-first author profile persisted under `tiny_authors_user_v1`.
class User {
  const User({
    required this.id,
    required this.name,
    required this.avatarId,
    required this.hasCompletedWelcome,
    required this.themeMode,
    required this.favoritePromptIds,
    required this.unlockedBadgeIds,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String avatarId;
  final bool hasCompletedWelcome;
  final AppThemePreference themeMode;
  final List<String> favoritePromptIds;
  final List<String> unlockedBadgeIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Creates a friendly default profile before onboarding is completed.
  factory User.defaultProfile() {
    final now = DateTime.now();
    return User(
      id: 'local-author-1',
      name: 'Young Author',
      avatarId: 'fox',
      hasCompletedWelcome: false,
      themeMode: AppThemePreference.light,
      favoritePromptIds: const <String>[],
      unlockedBadgeIds: const <String>[],
      createdAt: now,
      updatedAt: now,
    );
  }

  User copyWith({
    String? id,
    String? name,
    String? avatarId,
    bool? hasCompletedWelcome,
    AppThemePreference? themeMode,
    List<String>? favoritePromptIds,
    List<String>? unlockedBadgeIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarId: avatarId ?? this.avatarId,
      hasCompletedWelcome: hasCompletedWelcome ?? this.hasCompletedWelcome,
      themeMode: themeMode ?? this.themeMode,
      favoritePromptIds:
          List<String>.unmodifiable(favoritePromptIds ?? this.favoritePromptIds),
      unlockedBadgeIds:
          List<String>.unmodifiable(unlockedBadgeIds ?? this.unlockedBadgeIds),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'avatarId': avatarId,
      'hasCompletedWelcome': hasCompletedWelcome,
      'themeMode': themeMode.name,
      'favoritePromptIds': favoritePromptIds,
      'unlockedBadgeIds': unlockedBadgeIds,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    final fallback = DateTime.now();
    return User(
      id: (json['id'] as String?)?.trim().isNotEmpty == true
          ? (json['id'] as String).trim()
          : 'local-author-1',
      name: (json['name'] as String?)?.trim().isNotEmpty == true
          ? (json['name'] as String).trim()
          : 'Young Author',
      avatarId: (json['avatarId'] as String?)?.trim().isNotEmpty == true
          ? (json['avatarId'] as String).trim()
          : 'fox',
      hasCompletedWelcome: json['hasCompletedWelcome'] as bool? ?? false,
      themeMode: AppThemePreference.fromName(json['themeMode'] as String?),
      favoritePromptIds: _stringList(json['favoritePromptIds']),
      unlockedBadgeIds: _stringList(json['unlockedBadgeIds']),
      createdAt: _parseDate(json['createdAt']) ?? fallback,
      updatedAt: _parseDate(json['updatedAt']) ?? fallback,
    );
  }

  static List<String> _stringList(Object? raw) {
    if (raw is! List) {
      return const <String>[];
    }
    return List<String>.unmodifiable(
      raw.whereType<String>().where((item) => item.isNotEmpty),
    );
  }

  static DateTime? _parseDate(Object? raw) {
    if (raw is String) {
      return DateTime.tryParse(raw);
    }
    return null;
  }
}
