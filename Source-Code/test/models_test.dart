import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiny_authors/models/ebook.dart';
import 'package:tiny_authors/models/family_reaction.dart';
import 'package:tiny_authors/models/picture_prompt.dart';
import 'package:tiny_authors/models/story.dart';
import 'package:tiny_authors/models/story_page.dart';
import 'package:tiny_authors/models/teacher_review.dart';
import 'package:tiny_authors/models/user.dart';
import 'package:tiny_authors/models/word_suggestion.dart';
import 'package:tiny_authors/services/local_storage_service.dart';
import 'package:tiny_authors/services/story_repository.dart';
import 'package:tiny_authors/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Core model JSON round-trip', () {
    test('User serializes and falls back safely on missing fields', () {
      final now = DateTime.utc(2026, 12, 24, 9, 0);
      final user = User(
        id: 'u-1',
        name: 'Maya',
        avatarId: 'owl',
        hasCompletedWelcome: true,
        themeMode: AppThemePreference.dark,
        favoritePromptIds: const <String>['prompt-forest-castle'],
        unlockedBadgeIds: const <String>['badge-first-tale'],
        createdAt: now,
        updatedAt: now,
      );

      final decoded = User.fromJson(user.toJson());
      expect(decoded.id, 'u-1');
      expect(decoded.name, 'Maya');
      expect(decoded.avatarId, 'owl');
      expect(decoded.hasCompletedWelcome, isTrue);
      expect(decoded.themeMode, AppThemePreference.dark);
      expect(decoded.favoritePromptIds, <String>['prompt-forest-castle']);
      expect(decoded.unlockedBadgeIds, <String>['badge-first-tale']);

      final fallback = User.fromJson(<String, dynamic>{'name': '  '});
      expect(fallback.name, 'Young Author');
      expect(fallback.avatarId, 'fox');
      expect(fallback.themeMode, AppThemePreference.light);
    });

    test('Story serializes pages, reactions, review, and counts words', () {
      final now = DateTime.utc(2026, 12, 24, 10, 0);
      final story = Story(
        id: 's-1',
        userId: 'u-1',
        title: 'Cloud Puppy',
        authorName: 'Maya',
        promptId: 'prompt-cloud-train',
        coverIllustrationId: 'cloud_train',
        coverColorHex: '#E86FB0',
        pages: const <StoryPage>[
          StoryPage(
            id: 'p-1',
            pageNumber: 1,
            text: 'A fluffy puppy jumped across silver clouds.',
            illustrationId: 'cloud_train',
            caption: 'Sky leap',
          ),
        ],
        status: StoryStatus.reviewed,
        isFavorite: true,
        usedPowerWords: const <String>['fluffy', 'silver'],
        familyReactions: <FamilyReaction>[
          FamilyReaction(
            id: 'r-1',
            fromName: 'Mom',
            sticker: ReactionSticker.star,
            note: 'So cute!',
            createdAt: now,
          ),
        ],
        teacherReview: TeacherReview(
          teacherName: 'Ms. Rivera',
          starRating: 5,
          creativityScore: 5,
          vocabularyScore: 4,
          spellingScore: 5,
          flowScore: 5,
          stickers: const <String>['Super Imagination'],
          comment: 'Wonderful imagery!',
          nextChallenge: 'Add one sound word.',
          reviewedAt: now,
        ),
        createdAt: now,
        updatedAt: now,
      );

      final decoded = Story.fromJson(story.toJson());
      expect(decoded.title, 'Cloud Puppy');
      expect(decoded.totalWordCount, 7);
      expect(decoded.isFavorite, isTrue);
      expect(decoded.status, StoryStatus.reviewed);
      expect(decoded.familyReactions.single.sticker, ReactionSticker.star);
      expect(decoded.teacherReview?.averageRubricScore, 4.75);
    });

    test('PicturePrompt, WordSuggestion, and EBook serialize cleanly', () {
      final now = DateTime.utc(2026, 12, 24, 11, 0);

      const prompt = PicturePrompt(
        id: 'p-1',
        title: 'Ocean Parade',
        category: 'Animals',
        ageGroup: '5-8',
        illustrationId: 'ocean_turtle',
        starterSentence: 'A lantern turtle waved.',
        guidingQuestions: <String>['Where does it go?'],
        recommendedWordIds: <String>['gentle'],
        accentColorHex: '#2BB6B4',
      );
      expect(PicturePrompt.fromJson(prompt.toJson()).title, 'Ocean Parade');

      const suggestion = WordSuggestion(
        id: 'w-1',
        word: 'shimmering',
        category: WordCategory.describing,
        plainWord: 'shiny',
        examplePhrase: 'The shimmering pond glowed.',
        kind: WordSuggestionKind.synonym,
      );
      final decodedWord = WordSuggestion.fromJson(suggestion.toJson());
      expect(decodedWord.word, 'shimmering');
      expect(decodedWord.kind, WordSuggestionKind.synonym);

      final ebook = EBook(
        id: 'eb-1',
        storyId: 's-1',
        title: 'Cloud Puppy',
        authorName: 'Maya',
        coverIllustrationId: 'cloud_train',
        coverColorHex: '#E86FB0',
        pages: const <StoryPage>[],
        paperTheme: EBookPaperTheme.sky,
        fontScale: 1.2,
        wordCount: 42,
        exportedFormat: EBookExportFormat.html,
        summary: 'A sky adventure.',
        createdAt: now,
        updatedAt: now,
      );
      final decodedBook = EBook.fromJson(ebook.toJson());
      expect(decodedBook.paperTheme, EBookPaperTheme.sky);
      expect(decodedBook.fontScale, 1.2);
      expect(decodedBook.exportedFormat, EBookExportFormat.html);
    });
  });

  group('Persistence & AppState', () {
    test('seeds offline defaults and recovers from corrupted JSON', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        LocalStorageService.userKey: '{not valid json',
        LocalStorageService.storiesKey: 'broken-list',
      });

      final storage = await LocalStorageService.create();
      final repo = StoryRepository(storage);
      final state = AppState(repository: repo);
      await state.initialize();

      expect(state.isInitialized, isTrue);
      expect(state.lastNotice, isNotNull);
      expect(state.prompts.length, 8);
      expect(state.stories.length, 2);
      expect(state.latestDraft, isNotNull);
      expect(state.latestTeacherReviewStory, isNotNull);
    });

    test('persists onboarding, theme preference, and favourite toggle', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});

      final storage = await LocalStorageService.create();
      final state = AppState(repository: StoryRepository(storage));
      await state.initialize();

      await state.completeWelcome(authorName: 'Leo', avatarId: 'rocket');
      await state.setThemePreference(AppThemePreference.dark);
      final draftId = state.latestDraft!.id;
      await state.toggleStoryFavorite(draftId);

      // Re-create AppState from same SharedPreferences to verify persistence.
      final reloadedState = AppState(repository: StoryRepository(storage));
      await reloadedState.initialize();

      expect(reloadedState.user.hasCompletedWelcome, isTrue);
      expect(reloadedState.user.name, 'Leo');
      expect(reloadedState.user.avatarId, 'rocket');
      expect(reloadedState.user.themeMode, AppThemePreference.dark);
      expect(
        reloadedState.stories.firstWhere((s) => s.id == draftId).isFavorite,
        isTrue,
      );
    });
  });
}
