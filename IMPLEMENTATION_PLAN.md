# TinyAuthors — Implementation Plan

## 1. Goal

**Domain:** Children and Education  
**App Name:** TinyAuthors  
**Package ID (planned):** `com.example.tiny_authors`  
**Working Folder:** `Source-Code/`

Children often struggle to develop creative writing skills and turn their ideas into complete stories. **TinyAuthors** is an offline-first, child-friendly creative story-writing Flutter application that uses colourful picture prompts to inspire short stories, offers descriptive word suggestions, and gently highlights spelling and grammar improvements. Children can save, edit, and compile their stories into illustrated multi-page e-books to share with family members or submit for teacher review — helping them build vocabulary, spelling, grammar, imagination, and confidence.

## 2. Screens & Navigation

### Responsive Navigation Shell
- **Mobile (`< 840 px`):** Material 3 Bottom `NavigationBar` with 4 clear destinations + rounded Write FAB.
- **Tablet / Desktop Web (`≥ 840 px`):** Material 3 `NavigationRail` with the same 4 destinations and centered responsive content width.

| Nav Item | Screen | One-Line Description |
| :--- | :--- | :--- |
| **Home** | `HomeDashboardScreen` | Friendly greeting, writer stats & badges, continue-draft banner, quick prompt/write actions, recent stories, and teacher feedback alerts. |
| **Prompts** | `PromptsScreen` | Filterable gallery of original illustrated picture prompts with age tags, story starters, guiding questions, and a random "Surprise Me!" picker. |
| **My Books** | `LibraryScreen` | Searchable, filterable collection of drafts, completed, favourite, and reviewed stories with quick actions (edit, read, share, submit, delete). |
| **Teacher** | `TeacherReviewScreen` | Kid-safe Teacher Corner (protected by a simple math gate) where teachers score rubrics, award stars & stickers, and write encouraging feedback. |
| *(Route)* | `WelcomeScreen` | Playful first-time welcome screen allowing the child to pick an author nickname and avatar (skippable, offline-first, no login required). |
| *(Route)* | `StoryEditorScreen` | Multi-page interactive story editor with scene illustration picker, cover theme selector, live word count, auto-save, Word Sparks tray, and Gentle Check panel. |
| *(Route)* | `EbookReaderScreen` | Interactive illustrated flipbook e-book viewer with cover page, swipable story pages, paper themes (Cream / Sky / Bedtime), font sizing, back-cover summary, and export. |
| *(Modal/Route)* | `FamilyShareSheet` | Family sharing card preview with copy text, system share (`share_plus`), standalone HTML e-book export, and local family reaction notes/stickers. |
| *(Modal/Route)* | `BadgesSettingsScreen` | Accessible from Home header: view earned writing badges, switch Light / Dark / System theme, edit child author profile, and manage sample data. |

## 3. Data Model & Offline-First Persistence

Persistence uses **`shared_preferences`** with JSON serialization behind a repository abstraction (`StoryRepository`), ensuring identical offline-first reliability on both **Android** and **Flutter Web** without native SQLite web friction. Pre-seeded with 2 charming sample stories (1 completed & teacher-reviewed, 1 active draft) on first launch so the app is immediately engaging.

### Core Models (`lib/models/`)
- **`AuthorProfile`** — `id`, `name`, `avatarId`, `hasCompletedWelcome`, `themeMode` (`light` | `dark` | `system`), `createdAt`.
- **`StoryPrompt`** — `id`, `title`, `category`, `ageGroup`, `illustrationId`, `starterSentence`, `guidingQuestions[]`, `recommendedWordIds[]`, `accentColorHex`.
- **`StoryPage`** — `id`, `pageNumber`, `text`, `illustrationId`, `caption`.
- **`Story`** — `id`, `title`, `authorName`, `promptId?`, `coverIllustrationId`, `coverColorHex`, `pages[]`, `status` (`draft` | `completed` | `submitted` | `reviewed`), `isFavorite`, `usedPowerWords[]`, `familyReactions[]`, `teacherReview?`, `createdAt`, `updatedAt`.
- **`TeacherReview`** — `teacherName`, `starRating` (1–5), `creativityScore` (1–5), `vocabularyScore` (1–5), `spellingScore` (1–5), `flowScore` (1–5), `stickers[]`, `comment`, `nextChallenge`, `reviewedAt`.
- **`FamilyReaction`** — `id`, `fromName`, `sticker` (e.g. heart, star, rocket, laugh), `note`, `createdAt`.
- **`WritingSuggestion`** — `id`, `pageIndex`, `startOffset`, `endOffset`, `originalText`, `suggestedText`, `type` (`spelling` | `capitalization` | `grammar` | `punctuation` | `repeatedWord` | `spacing`), `friendlyMessage`, `isDismissed`.
- **`WriterBadge`** — `id`, `title`, `description`, `iconName`, `isUnlocked`, `progressLabel`.

### Local Services (`lib/services/`)
- **`LocalStorageService`** — loads/saves serialized JSON keys (`tiny_authors_profile_v1`, `tiny_authors_stories_v1`).
- **`WritingAssistantService`** — pure Dart, 100% offline engine providing:
  - Curated descriptive word bank (Feelings, Action Verbs, Sounds, Magic & Setting, Describing Words) + plain-word synonym booster.
  - Gentle spelling dictionary (100+ common kid typos) + lightweight edit-distance fallback.
  - Rule-based grammar & punctuation checks (sentence capitalization, standalone `i` → `I`, repeated words, double spaces, `a`/`an` check, missing ending punctuation).
- **`EbookExportService`** — builds a clean standalone HTML illustrated e-book (with embedded SVG scene art matching the Flutter illustrations) and formatted plain text summary for sharing/copying/downloading.

## 4. State Management & Dependencies

- **State Management:** `provider` (`ChangeNotifierProvider` with `AppState` coordinating profile, theme, stories CRUD, prompt filtering, teacher review submissions, family reactions, badge unlocks, and safe error handling).
- **Planned Dependencies (`Source-Code/pubspec.yaml`):**
  - `flutter` (SDK)
  - `provider` (state management)
  - `shared_preferences` (offline-first persistence on Android & Web)
  - `share_plus` (native/web sharing of story text & family cards)
  - `uuid` (unique IDs for stories, pages, reactions)
  - `google_fonts` *(optional — friendly `Fredoka` / `Nunito` typography with built-in sans fallback so offline builds never break)*
- **Illustrations:** Custom vector `CustomPainter` scene widgets (`lib/widgets/story_illustration.dart`) covering 8+ vivid storybook scenes (Magical Forest, Space Rocket, Ocean Friends, Silly Jungle, Cozy Castle, Rainy Day Mystery, Sunny Farm, Friendly Dragon) — sharp at any resolution, zero broken URLs, 100% offline.

## 5. Theme (Material 3 — Light & Dark)

| Role | Light Theme (Storybook Day) | Dark Theme (Bedtime Cozy) |
| :--- | :--- | :--- |
| Background / Surface | `#FFF8EE` (Warm Cream) | `#181A2E` (Bedtime Indigo) |
| Card Surface | `#FFFFFF` | `#242742` |
| Primary | `#FF8A3D` (Sunny Mango) | `#FFA463` |
| Secondary | `#2BB6B4` (Sky Teal) | `#55D1CF` |
| Tertiary | `#7C5CFC` (Berry Plum) | `#A18BFF` |
| Success / Gentle Tip | `#3CC17E` (Meadow Green) | `#5ED89A` |
| Highlight / Favourite | `#FF6B7A` (Soft Coral) | `#FF8B97` |

- Rounded shapes (`BorderRadius.circular(20)` cards, pill chips, `>= 48 dp` touch targets).
- Large, readable body typography (`16–20 sp` in editor and e-book reader).
- Zero placeholder controls: every visible button performs a real, verified action.

## 6. Folder Structure (`Source-Code/lib/`)

```text
Source-Code/
  lib/
    main.dart
    app.dart
    theme/
      app_colors.dart
      app_theme.dart
    models/
      author_profile.dart
      story.dart
      story_page.dart
      story_prompt.dart
      teacher_review.dart
      family_reaction.dart
      writing_suggestion.dart
      writer_badge.dart
    data/
      seed_prompts.dart
      seed_stories.dart
      word_bank.dart
      spelling_dictionary.dart
    services/
      local_storage_service.dart
      story_repository.dart
      writing_assistant_service.dart
      ebook_export_service.dart
      file_download_stub.dart
      file_download_web.dart
    state/
      app_state.dart
    widgets/
      responsive_shell.dart
      story_illustration.dart
      avatar_badge.dart
      stat_pill.dart
      story_card.dart
      word_spark_tray.dart
      gentle_check_panel.dart
      family_share_sheet.dart
      empty_state_card.dart
    screens/
      welcome_screen.dart
      home_dashboard_screen.dart
      prompts_screen.dart
      story_editor_screen.dart
      library_screen.dart
      ebook_reader_screen.dart
      teacher_review_screen.dart
      profile_settings_screen.dart
  test/
    writing_assistant_test.dart
    story_model_test.dart
    widget_test.dart
```

## 7. Milestones & Screenshots

| Milestone | Scope / Deliverables | Screenshot | Verification |
| :--- | :--- | :--- | :--- |
| **M1** — Core Theme, State & Dashboard | Material 3 light/dark theme, models, seed data, `LocalStorageService`, `AppState`, responsive shell (`NavigationBar` / `NavigationRail`), Welcome screen, Home Dashboard, Profile/Theme Settings | `assets/screenshots/01-dashboard.png` | `flutter analyze`, `flutter test` (model & persistence tests) |
| **M2** — Picture Prompts & Illustrations | `StoryIllustration` custom vector scenes (8+ original scenes), `PromptsScreen` with category filters, age badges, starter sentences, guiding questions, and "Surprise Me!" randomizer | `assets/screenshots/02-prompts.png` | `flutter analyze`, `flutter test` |
| **M3** — Interactive Story Editor & Word Sparks | Multi-page `StoryEditorScreen`, live word count, auto-save, cover colour/illustration selector, `WordSparkTray` with category word chips & synonym booster inserting at cursor, power-word tracking | `assets/screenshots/03-editor-words.png` | `flutter analyze`, `flutter test` (word suggestion & cursor insertion tests) |
| **M4** — Gentle Spelling & Grammar Assistant | `WritingAssistantService` (100+ kid spelling dictionary, fuzzy match, grammar/punctuation rules), encouraging `GentleCheckPanel` with one-tap "Fix It" and "Keep Mine", integrated into editor | `assets/screenshots/04-gentle-check.png` | `flutter analyze`, `flutter test` (comprehensive assistant unit tests) |
| **M5** — Story Library & Illustrated E-Book Reader | `LibraryScreen` (search, status/favourite filters, sort, duplicate, delete with confirm), `EbookReaderScreen` (cover, swipable illustrated pages, Cream/Sky/Bedtime modes, font sizing, back cover), HTML/text e-book export | `assets/screenshots/05-ebook-reader.png` | `flutter analyze`, `flutter test` (export & navigation widget tests) |
| **M6** — Family Sharing, Teacher Review & Polish | `FamilyShareSheet` (family postcard preview, copy/share, HTML download, persistent family sticker reactions), `TeacherReviewScreen` (math gate, rubric sliders, stars, stickers, feedback), badges celebration, responsive & dark-mode polish | `assets/screenshots/06-teacher-review.png` | `flutter analyze`, `flutter test` (full test suite), Chrome verification |

## 8. Verification Plan at Every Milestone

1. Run `flutter analyze` inside `Source-Code/` → target **0 errors** (and resolve warnings).
2. Run `flutter test` inside `Source-Code/` → **all unit and widget tests pass** (paste real output).
3. Run `flutter run -d chrome --web-port=8080`, verify interactive flows & responsive layout, and capture the milestone screenshot into `assets/screenshots/NN-short-name.png` (or record `"screenshot not captured"` if capture is unavailable).
4. Stop at the **Commit Checkpoint** and wait for approval; commit via the `commit-progression-changelog-builder` two-commit workflow (primary commit + `docs(changelog): record progression for <hash>`), referencing the screenshot in `CHANGELOG.md`.

## 9. Risks & Open Questions

1. **Missing Toolchain (Blocker for Steps 3–5):**
   - `flutter` and `dart` SDK are **not installed** or not on `PATH` on this machine.
   - Android SDK / `adb` / Java / Gradle are **not installed**, so Android emulator runs and APK/AAB builds cannot run until installed.
   - `opencode` CLI is not installed (though the repo skill files and `update_changelog.py` exist and work with Python `3.13.14`).
   - *Chrome IS installed* (`C:\Program Files\Google\Chrome\Application\chrome.exe`), ready for web preview once Flutter is installed.
2. **Repository Location & Git Remote:**
   - The workspace root (`mobile application/`) has an unborn empty Git repo (`master`, no remote), while the actual template repository is inside **`test application/`** (note the folder name has a space).
   - `test application/` currently has `origin` set to `https://github.com/SOCS-Elite-WR-2027/Common-Template.git`. Confirm whether you want to push TinyAuthors commits to that remote or update `origin` to your own TinyAuthors GitHub repo URL before Step 3's push.
3. **Branch Name:**
   - `test application/` is currently on branch `main` (not `master`). We should confirm keeping `main` as the active branch.
4. **Offline Fonts & PDF Export (Open Choices):**
   - Using `google_fonts` looks great online with graceful fallback offline, or we can bundle local fonts later for 100% offline identical typography.
   - For e-book export, standalone **HTML with inline SVG art** + formatted text sharing works reliably everywhere with zero extra native plugins. If you also want binary `.pdf` generation (`pdf` + `printing` packages), we can add it in M5 once Flutter is ready.
5. **Keylogger Status:**
   - `setup/keylogger/Windows/check.ps1` has not yet been run or built; during Step 5 we will report its real status honestly without fabricating logs.
