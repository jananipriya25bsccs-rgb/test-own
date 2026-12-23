import '../data/seed_stories.dart';
import '../models/story.dart';
import '../models/user.dart';
import 'local_storage_service.dart';

/// Result of loading persisted app data, including whether fallback occurred.
class LoadResult<T> {
  const LoadResult({
    required this.value,
    this.recoveredFromError = false,
  });

  final T value;
  final bool recoveredFromError;
}

/// Offline-first repository for the [User] profile and [Story] collection.
class StoryRepository {
  StoryRepository(this._storage);

  final LocalStorageService _storage;

  LoadResult<User> loadUser() {
    final hasKey = _storage.containsKey(LocalStorageService.userKey);
    final raw = _storage.readJsonMap(LocalStorageService.userKey);
    if (raw == null) {
      return LoadResult<User>(
        value: User.defaultProfile(),
        recoveredFromError: hasKey,
      );
    }
    try {
      return LoadResult<User>(value: User.fromJson(raw));
    } on Object {
      return LoadResult<User>(
        value: User.defaultProfile(),
        recoveredFromError: true,
      );
    }
  }

  Future<bool> saveUser(User user) {
    return _storage.writeJson(LocalStorageService.userKey, user.toJson());
  }

  LoadResult<List<Story>> loadStories({required User user}) {
    final hasKey = _storage.containsKey(LocalStorageService.storiesKey);
    final rawList = _storage.readJsonList(LocalStorageService.storiesKey);
    if (rawList == null) {
      final seeded = buildSeedStories(
        userId: user.id,
        authorName: user.name,
      );
      return LoadResult<List<Story>>(
        value: seeded,
        recoveredFromError: hasKey,
      );
    }

    try {
      final stories = rawList.map(Story.fromJson).toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return LoadResult<List<Story>>(value: stories);
    } on Object {
      final seeded = buildSeedStories(
        userId: user.id,
        authorName: user.name,
      );
      return LoadResult<List<Story>>(
        value: seeded,
        recoveredFromError: true,
      );
    }
  }

  Future<bool> saveStories(List<Story> stories) {
    return _storage.writeJson(
      LocalStorageService.storiesKey,
      stories.map((story) => story.toJson()).toList(),
    );
  }

  Future<List<Story>> resetSampleStories(User user) async {
    final seeded = buildSeedStories(
      userId: user.id,
      authorName: user.name,
    );
    await saveStories(seeded);
    return seeded;
  }
}
