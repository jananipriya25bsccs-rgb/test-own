import 'package:flutter/material.dart';

import '../data/seed_prompts.dart';
import '../models/picture_prompt.dart';
import '../models/story.dart';
import '../models/user.dart';
import '../models/writer_badge.dart';
import '../services/story_repository.dart';

/// Central observable state for TinyAuthors (offline-first, persisted locally).
class AppState extends ChangeNotifier {
  AppState({required StoryRepository repository}) : _repository = repository;

  final StoryRepository _repository;

  User _user = User.defaultProfile();
  List<Story> _stories = <Story>[];
  List<PicturePrompt> _prompts = buildSeedPrompts();
  bool _isInitialized = false;
  String? _lastNotice;

  User get user => _user;
  List<Story> get stories => List<Story>.unmodifiable(_stories);
  List<PicturePrompt> get prompts => List<PicturePrompt>.unmodifiable(_prompts);
  bool get isInitialized => _isInitialized;
  String? get lastNotice => _lastNotice;

  ThemeMode get themeMode {
    switch (_user.themeMode) {
      case AppThemePreference.light:
        return ThemeMode.light;
      case AppThemePreference.dark:
        return ThemeMode.dark;
      case AppThemePreference.system:
        return ThemeMode.system;
    }
  }

  int get totalStoriesWritten => _stories.length;

  int get totalWordsWritten =>
      _stories.fold<int>(0, (sum, story) => sum + story.totalWordCount);

  int get totalPowerWordsUsed => _stories
      .expand((story) => story.usedPowerWords)
      .map((word) => word.toLowerCase())
      .toSet()
      .length;

  int get reviewedStoriesCount => _stories
      .where((story) =>
          story.status == StoryStatus.reviewed && story.teacherReview != null)
      .length;

  Story? get latestDraft {
    final drafts = _stories
        .where((story) => story.status == StoryStatus.draft)
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return drafts.isEmpty ? null : drafts.first;
  }

  Story? get latestTeacherReviewStory {
    final reviewed = _stories
        .where((story) => story.teacherReview != null)
        .toList()
      ..sort(
        (a, b) => b.teacherReview!.reviewedAt
            .compareTo(a.teacherReview!.reviewedAt),
      );
    return reviewed.isEmpty ? null : reviewed.first;
  }

  List<Story> get recentStories {
    final sorted = List<Story>.from(_stories)
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return sorted;
  }

  /// Computes writer badge unlock status dynamically from current stories.
  List<WriterBadge> get badges {
    final storiesCount = totalStoriesWritten;
    final wordsCount = totalWordsWritten;
    final powerCount = totalPowerWordsUsed;
    final reviewedCount = reviewedStoriesCount;

    return <WriterBadge>[
      WriterBadge(
        id: 'badge-first-tale',
        title: 'First Story',
        description: 'Begin your very first TinyAuthors book.',
        iconName: 'auto_stories',
        isUnlocked: storiesCount >= 1,
        progressLabel: '${storiesCount.clamp(0, 1)}/1 story',
      ),
      WriterBadge(
        id: 'badge-word-spark',
        title: 'Word Sparkler',
        description: 'Use 5 descriptive power words across your stories.',
        iconName: 'auto_awesome',
        isUnlocked: powerCount >= 5,
        progressLabel: '${powerCount.clamp(0, 5)}/5 words',
      ),
      WriterBadge(
        id: 'badge-word-smith',
        title: 'Story Explorer',
        description: 'Write 75 words in total across your books.',
        iconName: 'edit_note',
        isUnlocked: wordsCount >= 75,
        progressLabel: '${wordsCount.clamp(0, 75)}/75 words',
      ),
      WriterBadge(
        id: 'badge-teacher-star',
        title: 'Teacher Star',
        description: 'Receive encouraging feedback from a teacher.',
        iconName: 'star',
        isUnlocked: reviewedCount >= 1,
        progressLabel: '${reviewedCount.clamp(0, 1)}/1 review',
      ),
    ];
  }

  int get unlockedBadgeCount =>
      badges.where((badge) => badge.isUnlocked).length;

  /// Loads persisted user & stories (or seeds safe defaults on first launch).
  Future<void> initialize() async {
    _prompts = buildSeedPrompts();
    final userLoad = _repository.loadUser();
    _user = userLoad.value;

    final storyLoad = _repository.loadStories(user: _user);
    _stories = storyLoad.value;

    // Persist seeded defaults on first launch so storage is always populated.
    if (userLoad.recoveredFromError || storyLoad.recoveredFromError) {
      _lastNotice =
          'We restored safe defaults because some saved data could not be read.';
    }

    await _syncBadgesAndSaveUser(persistStories: storyLoad.recoveredFromError);
    await _repository.saveStories(_stories);
    _isInitialized = true;
    notifyListeners();
  }

  void clearNotice() {
    if (_lastNotice != null) {
      _lastNotice = null;
      notifyListeners();
    }
  }

  /// Completes (or skips) the Welcome onboarding screen.
  Future<void> completeWelcome({
    String? authorName,
    String? avatarId,
  }) async {
    final trimmed = authorName?.trim() ?? '';
    final resolvedName = trimmed.isEmpty ? _user.name : trimmed;
    final resolvedAvatar =
        (avatarId != null && avatarId.trim().isNotEmpty) ? avatarId : _user.avatarId;

    _user = _user.copyWith(
      name: resolvedName,
      avatarId: resolvedAvatar,
      hasCompletedWelcome: true,
      updatedAt: DateTime.now(),
    );

    // Keep sample stories attributed to the chosen author nickname.
    _stories = _stories
        .map(
          (story) => story.userId == _user.id
              ? story.copyWith(authorName: resolvedName)
              : story,
        )
        .toList();

    await _repository.saveUser(_user);
    await _repository.saveStories(_stories);
    notifyListeners();
  }

  /// Updates the author nickname and/or avatar from Profile & Settings.
  Future<void> updateProfile({
    required String name,
    required String avatarId,
  }) async {
    final trimmed = name.trim();
    final resolvedName = trimmed.isEmpty ? 'Young Author' : trimmed;

    _user = _user.copyWith(
      name: resolvedName,
      avatarId: avatarId,
      updatedAt: DateTime.now(),
    );

    _stories = _stories
        .map(
          (story) => story.userId == _user.id
              ? story.copyWith(authorName: resolvedName)
              : story,
        )
        .toList();

    await _repository.saveUser(_user);
    await _repository.saveStories(_stories);
    notifyListeners();
  }

  /// Switches theme mode (Light / Dark / System) and persists immediately.
  Future<void> setThemePreference(AppThemePreference preference) async {
    if (_user.themeMode == preference) {
      return;
    }
    _user = _user.copyWith(
      themeMode: preference,
      updatedAt: DateTime.now(),
    );
    await _repository.saveUser(_user);
    notifyListeners();
  }

  /// Toggles favourite state on a story and saves locally.
  Future<void> toggleStoryFavorite(String storyId) async {
    final index = _stories.indexWhere((story) => story.id == storyId);
    if (index == -1) {
      return;
    }
    final current = _stories[index];
    final updated = current.copyWith(
      isFavorite: !current.isFavorite,
      updatedAt: DateTime.now(),
    );
    final next = List<Story>.from(_stories);
    next[index] = updated;
    _stories = next;
    await _repository.saveStories(_stories);
    notifyListeners();
  }

  /// Restores the original 2 pre-seeded sample stories.
  Future<void> restoreSampleStories() async {
    _stories = await _repository.resetSampleStories(_user);
    await _syncBadgesAndSaveUser();
    notifyListeners();
  }

  Future<void> _syncBadgesAndSaveUser({bool persistStories = false}) async {
    final unlockedIds = badges
        .where((badge) => badge.isUnlocked)
        .map((badge) => badge.id)
        .toList();
    _user = _user.copyWith(
      unlockedBadgeIds: unlockedIds,
      updatedAt: DateTime.now(),
    );
    await _repository.saveUser(_user);
    if (persistStories) {
      await _repository.saveStories(_stories);
    }
  }
}
