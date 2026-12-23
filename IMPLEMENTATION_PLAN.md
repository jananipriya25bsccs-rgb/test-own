# TinyAuthors — Implementation Plan

## 1. Goal

**Domain:** Children and Education  
**App Name:** TinyAuthors  
**Package ID (planned):** `com.example.tiny_authors`  
**Working Folder:** `Source-Code/`

### Problem Statement
Children often struggle to develop creative writing skills, build rich vocabulary, and turn their initial ideas into complete stories without feeling overwhelmed or discouraged by strict correction tools.

### Expected Outcome
**TinyAuthors** is an offline-first, child-friendly creative story-writing Flutter mobile application (supporting Android and Flutter Web) where children can pick colourful picture prompts, write short multi-page stories with encouraging descriptive word suggestions and gentle spelling/grammar hints, save and edit their work locally, compile stories into illustrated e-books, share them with family members, and submit them for teacher review — helping them grow in vocabulary, spelling, grammar, imagination, and confidence.

## 2. Screens & Bottom Navigation

### Bottom Navigation Items
- **Mobile (`< 840 px`):** Material 3 Bottom `NavigationBar` with 4 destinations (**Home**, **Prompts**, **My Books**, **Teacher**) plus a rounded **Write** floating action button.
- **Tablet / Desktop Web (`>= 840 px`):** Material 3 `NavigationRail` mirroring the same 4 destinations with centered responsive content width.

| Nav Item | Screen | One-Line Description |
| :--- | :--- | :--- |
| **Home** | `HomeDashboardScreen` | Friendly greeting, writer stats and badges, continue-draft banner, quick write/prompt actions, recent stories, and teacher feedback alerts. |
| **Prompts** | `PromptsScreen` | Filterable gallery of illustrated picture prompts with age tags, story starters, guiding questions, and a "Surprise Me!" random picker. |
| **My Books** | `LibraryScreen` | Searchable, filterable library of drafts, completed, favourite, and reviewed stories with quick actions to edit, read, share, submit, or delete. |
| **Teacher** | `TeacherReviewScreen` | Kid-safe Teacher Corner (behind a simple math gate) where teachers score rubrics, award stars and stickers, and leave encouraging comments. |
| *(Route)* | `WelcomeScreen` | Playful first-time onboarding screen where the child chooses an author nickname and avatar (skippable, offline-first, no login required). |
| *(Route)* | `StoryEditorScreen` | Multi-page story editor with scene illustration picker, cover colour selector, live word count, auto-save, Word Sparks tray, and Gentle Check panel. |
| *(Route)* | `EbookReaderScreen` | Illustrated flipbook e-book viewer with cover page, swipable story pages, paper themes (Cream / Sky / Bedtime), font sizing, back cover, and export. |
| *(Modal/Route)* | `FamilyShareSheet` | Family sharing card preview with copy text, system share (`share_plus`), standalone HTML e-book download, and local family sticker reactions. |
| *(Modal/Route)* | `ProfileSettingsScreen` | Opened from the Home header to view earned writing badges, switch Light / Dark / System theme, edit the `User` profile, and manage sample data. |

## 3. Core Features

1. **Picture Prompts** — Original vector-illustrated storybook prompts filterable by category and age group, each with a starter sentence, guiding questions, recommended descriptive words, and a random "Surprise Me!" picker.
2. **Story Writing Editor** — Multi-page editor supporting page creation/reordering/deletion, scene illustration selection, cover styling, live word count, and debounced auto-save.
3. **Descriptive Word Suggestions** — Offline *Word Sparks* tray organized by category (Feelings, Action Verbs, Sounds, Magic & Setting, Describing Words) plus a plain-word synonym booster that inserts chosen words at the cursor and tracks power words used.
4. **Spelling and Grammar Assistance** — Encouraging *Gentle Check* panel powered by a 100+ common kid spelling dictionary, lightweight edit-distance fallback, and rule-based checks (capitalization, standalone `i` → `I`, repeated words, double spaces, `a`/`an`, missing ending punctuation) with one-tap "Fix It" and "Keep Mine" actions.
5. **Story Saving** — Automatic and manual local saving of drafts and finished stories, favourite toggling, status tracking (`draft`, `completed`, `submitted`, `reviewed`), duplicate, and delete with confirmation.
6. **Illustrated E-Book Creation** — One-tap compilation of any `Story` into an `EBook` with a cover page, illustrated story pages, reading theme options, font scaling, back-cover summary, and standalone HTML export with embedded inline SVG artwork.
7. **Family Sharing** — Child-friendly sharing postcard preview, formatted text copy, native/web sharing via `share_plus`, downloadable HTML e-book file, and local family reaction notes and stickers.
8. **Teacher Review** — Math-gate-protected Teacher Corner listing submitted stories, allowing rubric scoring (creativity, vocabulary, spelling, flow), star rating, sticker awards, encouraging feedback, and a next-story challenge.

## 4. Data Model

All models live under `Source-Code/lib/models/` with immutable-friendly fields and `toJson()` / `fromJson()` serialization.

### Required Core Models
- **`User`** (`user.dart`) — `id`, `name`, `avatarId`, `hasCompletedWelcome`, `themeMode` (`light` | `dark` | `system`), `favoritePromptIds[]`, `unlockedBadgeIds[]`, `createdAt`, `updatedAt`.
- **`Story`** (`story.dart`) — `id`, `userId`, `title`, `authorName`, `promptId?`, `coverIllustrationId`, `coverColorHex`, `pages[]` (`List<StoryPage>`), `status` (`draft` | `completed` | `submitted` | `reviewed`), `isFavorite`, `usedPowerWords[]`, `familyReactions[]`, `teacherReview?`, `createdAt`, `updatedAt`.
- **`PicturePrompt`** (`picture_prompt.dart`) — `id`, `title`, `category`, `ageGroup`, `illustrationId`, `starterSentence`, `guidingQuestions[]`, `recommendedWordIds[]`, `accentColorHex`.
- **`WordSuggestion`** (`word_suggestion.dart`) — `id`, `word`, `category` (`feelings` | `actions` | `sounds` | `setting` | `describing`), `plainWord?` (for synonym boosts), `examplePhrase`, `kind` (`descriptiveWord` | `synonym` | `spelling` | `capitalization` | `grammar` | `punctuation` | `repeatedWord` | `spacing`), `originalText?`, `suggestedText?`, `friendlyMessage?`, `pageIndex?`, `startOffset?`, `endOffset?`, `isDismissed`.
- **`EBook`** (`ebook.dart`) — `id`, `storyId`, `title`, `authorName`, `coverIllustrationId`, `coverColorHex`, `pages[]` (`List<StoryPage>`), `paperTheme` (`cream` | `sky` | `bedtime`), `fontScale`, `wordCount`, `exportedFormat` (`preview` | `html` | `text`), `summary`, `createdAt`, `updatedAt`.

### Supporting Models
- **`StoryPage`** (`story_page.dart`) — `id`, `pageNumber`, `text`, `illustrationId`, `caption`.
- **`TeacherReview`** (`teacher_review.dart`) — `teacherName`, `starRating` (1–5), `creativityScore` (1–5), `vocabularyScore` (1–5), `spellingScore` (1–5), `flowScore` (1–5), `stickers[]`, `comment`, `nextChallenge`, `reviewedAt`.
- **`FamilyReaction`** (`family_reaction.dart`) — `id`, `fromName`, `sticker` (`heart` | `star` | `rocket` | `laugh` | `trophy`), `note`, `createdAt`.
- **`WriterBadge`** (`writer_badge.dart`) — `id`, `title`, `description`, `iconName`, `isUnlocked`, `progressLabel`.

## 5. Local Persistence (Offline-First)

- **Storage Engine:** `shared_preferences` storing versioned JSON payloads behind `LocalStorageService` and `StoryRepository`, ensuring identical offline-first behavior on **Android** and **Flutter Web** with no SQLite web setup issues or network dependency.
- **Storage Keys:**
  - `tiny_authors_user_v1` — serialized `User` profile, theme preference, and badge state.
  - `tiny_authors_stories_v1` — serialized list of `Story` records (including pages, `familyReactions`, and `teacherReview`).
  - `tiny_authors_ebooks_v1` — serialized list of compiled `EBook` records and reading preferences (paper theme, font scale).
- **First-Launch Seed Data:** Ships with original sample `PicturePrompt` items (8+ scenes) and 2 pre-seeded sample stories (1 completed and teacher-reviewed, 1 active draft) so the app is immediately explorable offline with zero login.
- **Auto-Save & Error Safety:** Debounced auto-save runs while typing in the editor, and corrupted/missing JSON gracefully falls back to safe defaults with non-blocking user feedback.
- **Zero External Media Dependency:** All storybook illustrations are drawn locally using Flutter `CustomPainter` vector scenes, so images never break offline.

## 6. Theme (Material 3 — Light & Dark)

A colourful, playful, child-friendly visual style built with Material 3 (`useMaterial3: true`), rounded cards (`BorderRadius.circular(20)`), pill filter chips, touch targets `>= 48 dp`, and large readable editor/reader text (`16–20 sp`).

| Role | Light Theme (`Storybook Day`) | Dark Theme (`Bedtime Cozy`) |
| :--- | :--- | :--- |
| Background / Surface | `#FFF8EE` (Warm Cream) | `#181A2E` (Bedtime Indigo) |
| Card Surface | `#FFFFFF` | `#242742` |
| Primary | `#FF8A3D` (Sunny Mango) | `#FFA463` |
| Secondary | `#2BB6B4` (Sky Teal) | `#55D1CF` |
| Tertiary | `#7C5CFC` (Berry Plum) | `#A18BFF` |
| Success / Gentle Tip | `#3CC17E` (Meadow Green) | `#5ED89A` |
| Highlight / Favourite | `#FF6B7A` (Soft Coral) | `#FF8B97` |

- **Typography:** Friendly rounded display/body pairing (`Fredoka` / `Nunito` via optional `google_fonts`) with clean built-in sans-serif fallback so offline builds never fail.
- **State Management:** `provider` (`ChangeNotifierProvider` + `AppState`).
- **Planned Dependencies (`Source-Code/pubspec.yaml`):** `flutter` (SDK), `provider`, `shared_preferences`, `share_plus`, `uuid`, and optional `google_fonts`.

## 7. Folder Structure (`Source-Code/lib/`)

```text
Source-Code/
  lib/
    main.dart
    app.dart
    navigation/
      app_routes.dart
      app_router.dart
      responsive_shell.dart
    themes/
      app_colors.dart
      app_theme.dart
    models/
      user.dart
      story.dart
      story_page.dart
      picture_prompt.dart
      word_suggestion.dart
      ebook.dart
      teacher_review.dart
      family_reaction.dart
      writer_badge.dart
    services/
      local_storage_service.dart
      story_repository.dart
      ebook_repository.dart
      writing_assistant_service.dart
      ebook_export_service.dart
      file_download_stub.dart
      file_download_web.dart
    data/
      seed_prompts.dart
      seed_stories.dart
      word_bank.dart
      spelling_dictionary.dart
    state/
      app_state.dart
    widgets/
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
    models_test.dart
    writing_assistant_test.dart
    ebook_export_test.dart
    widget_test.dart
```

## 8. Milestones (M1–M6)

Each milestone is a self-contained, working, commit-ready increment.

| Milestone | Scope / Deliverables | Commit-Ready Increment |
| :--- | :--- | :--- |
| **M1** — Core Theme, Navigation, Persistence & Home | Material 3 Light/Dark `themes/`, core `models/` (`User`, `Story`, `PicturePrompt`, `WordSuggestion`, `EBook`, supporting models), `LocalStorageService`, `StoryRepository`, seed data, `AppState`, `navigation/` (`NavigationBar` / `NavigationRail`), `WelcomeScreen`, `HomeDashboardScreen`, and `ProfileSettingsScreen`. | App launches offline with onboarding, themed dashboard, working theme toggle, and persisted user profile. |
| **M2** — Picture Prompts & Custom Illustrations | `StoryIllustration` vector painter (8+ original scenes) and `PromptsScreen` with category filters, age badges, starter sentences, guiding questions, and "Surprise Me!" randomizer. | Children can browse, filter, randomize, and launch stories from illustrated picture prompts. |
| **M3** — Multi-Page Story Editor & Word Suggestions | `StoryEditorScreen` with multi-page tabs, cover/illustration pickers, live word count, debounced auto-save, and `WordSparkTray` (`WordSuggestion` chips + synonym booster inserting at cursor and tracking power words). | Children can create, edit, auto-save multi-page stories and insert descriptive word suggestions. |
| **M4** — Gentle Spelling & Grammar Assistant | `WritingAssistantService` (100+ kid spelling dictionary, fuzzy edit-distance match, grammar/punctuation rules) and `GentleCheckPanel` with one-tap "Fix It" and "Keep Mine" actions inside the editor. | Children receive encouraging offline spelling/grammar tips and can apply or dismiss fixes cleanly. |
| **M5** — Story Library & Illustrated E-Book Reader | `LibraryScreen` (search, status/favourite filters, sort, duplicate, delete confirmation), `EbookRepository`, `EbookReaderScreen` (cover, swipable illustrated pages, Cream/Sky/Bedtime themes, font sizing, back cover), and HTML/text `EbookExportService`. | Children can manage saved stories, compile them into illustrated `EBook`s, read them as flipbooks, and export HTML/text. |
| **M6** — Family Sharing, Teacher Review & Polish | `FamilyShareSheet` (postcard preview, copy/share, HTML download, persistent family sticker reactions), `TeacherReviewScreen` (math gate, rubric sliders, stars, stickers, feedback), badges celebration, responsive and dark-mode polish. | Full TinyAuthors loop works end-to-end: write, polish, save, read e-book, share with family, and review as teacher. |

## 9. Screenshots Plan

Follows the repository's sequential screenshot naming convention in `assets/screenshots/NN-short-name.png` (captured from Chrome running `flutter run -d chrome --web-port=8080`, or honestly recorded as `"screenshot not captured"` if capture is unavailable).

| Milestone | Screenshot File | What It Captures |
| :--- | :--- | :--- |
| **M1** | `assets/screenshots/01-dashboard.png` | Home Dashboard with Material 3 playful theme, writer stats, badges, and responsive navigation shell. |
| **M2** | `assets/screenshots/02-prompts.png` | Illustrated Picture Prompts gallery with category filters and "Surprise Me!" control. |
| **M3** | `assets/screenshots/03-editor-words.png` | Multi-page Story Editor with scene illustration picker and Word Sparks suggestion tray. |
| **M4** | `assets/screenshots/04-gentle-check.png` | Gentle Spelling & Grammar Check panel highlighting friendly suggestions and one-tap fixes. |
| **M5** | `assets/screenshots/05-ebook-reader.png` | Illustrated E-Book flipbook reader showing cover/page view, paper theme, and export control. |
| **M6** | `assets/screenshots/06-teacher-review.png` | Teacher Review Corner showing rubric scoring, star rating, sticker awards, and feedback card. |

## 10. Verification Plan at Every Milestone

1. Run `flutter analyze` inside `Source-Code/` → target **0 errors** (and resolve warnings).
2. Run `flutter test` inside `Source-Code/` → **all unit and widget tests pass** (paste real command output).
3. Run `flutter run -d chrome --web-port=8080`, manually verify interactive flows and responsive Light/Dark layout, and capture the milestone screenshot into `assets/screenshots/NN-short-name.png`.
4. Stop at the **Commit Checkpoint**, list changed files, wait for user approval, and commit via the `commit-progression-changelog-builder` two-commit workflow (primary commit + `docs(changelog): record progression for <hash>` referencing the screenshot) before pushing to `origin`.

## 11. Risks & Open Questions

1. **Missing Flutter & Android Toolchain (Blocker for Steps 3–5):**
   - `flutter`, `dart`, and `adb` are **not currently installed / not on `PATH`** on this machine, so scaffolding (`flutter create`), `flutter analyze`, `flutter test`, Chrome web runs, and APK/AAB builds cannot execute until the SDKs are installed.
2. **Repository Nesting & Active Branch:**
   - The workspace root (`mobile application/`) contains an unborn empty `.git` repository, while the active project repository lives in `test application/` on branch **`main`** (remote `origin` → `https://github.com/jananipriya25bsccs-rgb/test-own.git`). Confirm keeping `main` and this `origin` remote for future milestone pushes.
3. **Python Alias in Sandboxed Shell:**
   - Calling `python` in the sandbox hits an inaccessible Windows Store alias (`python.exe`). If `update_changelog.py` cannot be invoked directly, changelog entries must still match its exact format manually or via a verified Python path.
4. **Offline Typography & PDF Export Decisions (Unresolved):**
   - `google_fonts` looks playful online with fallback offline; confirm whether to bundle local `.ttf` files later for identical offline typography.
   - Standalone **HTML e-book export with embedded inline SVG** + plain text sharing works reliably on Android and Web without heavy native dependencies; confirm whether binary `.pdf` export (`pdf` + `printing` packages) is also desired in M5.
5. **Teacher Gate Security Scope:**
   - A simple math gate is suitable for an offline-first kids' classroom prototype (preventing accidental taps), not for multi-user authentication or secure grading.
6. **Keylogger Status:**
   - `setup/keylogger/Windows/klog_main.exe` exists (`143,952` bytes), and its latest recorded log (`2026-12-23__21-24-49.log`, `203` bytes) predates the latest editing session. Run `setup\keylogger\Windows\check.ps1` during Step 5 to report live logging status accurately without fabricating logs.
