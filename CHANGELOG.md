# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [f5cf6f8] - 2026-12-24 00:46:03 IST

- **Progression**: `bdda6ba` --> `4848aae` --> `f5cf6f8`
- **Old Commit Hash**: `bdda6ba`
- **New Commit Hash**: `f5cf6f8`
- **Timestamp (IST)**: `2026-12-24 00:46:03 IST`
- **Commit Message**: `feat(m1): add core theme, models, persistence, navigation shell, and home screens`

### Progression Summary
Implemented TinyAuthors Milestone M1 under Source-Code/ (32 new files) alongside the refined IMPLEMENTATION_PLAN.md (33 files changed, +4542 / -98 lines).
Added Material 3 light/dark themes, all 9 JSON-serializable data models, offline SharedPreferences persistence, 8 seed prompts, 2 seed stories, and AppState.
Built the responsive NavigationBar/NavigationRail shell, WelcomeScreen, HomeDashboardScreen, ProfileSettingsScreen, M1 widgets, and unit/widget tests.
flutter analyze, flutter test, and assets/screenshots/01-dashboard.png could not run because Flutter/Dart SDK is not installed (screenshot not captured).

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-23__21-24-49.log (203 bytes, 21:25:13 IST) predates both the IMPLEMENTATION_PLAN.md edits and M1 coding session.
Reconstructed text shows only a Windows Lock Screen event (21:24:49) and typing clearq (from cleqr[BACKSPACE][BACKSPACE]ar[BACKSPACE]q) in VS Code Welcome.
No Source-Code/ edits, IMPLEMENTATION_PLAN.md changes, or git commit commands appear in this log, so it does not capture the session that produced f5cf6f8.

---

## [bdda6ba] - 2026-12-23 23:00:35 IST

- **Progression**: `0bc95d4` --> `bdda6ba`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `bdda6ba`
- **Timestamp (IST)**: `2026-12-23 23:00:35 IST`
- **Commit Message**: `first commit`

### Progression Summary
Added IMPLEMENTATION_PLAN.md (172 lines) defining the offline-first TinyAuthors creative story-writing Flutter app.
Documented screens, responsive navigation, data models, local services, Material 3 themes, folder layout, and dependencies.
Outlined six build milestones with screenshot checkpoints, verification steps, toolchain risks, and open questions.

### Keylogger Report
Latest keylog setup/keylogger/Windows/logs/2026-12-23__21-24-49.log (203 bytes) covers an earlier window check at 21:24-21:25 IST.
Reconstructed text shows a Lock Screen event and typing clearq in VS Code Welcome (from cleqr[BACKSPACE][BACKSPACE]ar[BACKSPACE]q).
No edits to IMPLEMENTATION_PLAN.md or git commit commands appear in this log, so it does not capture the session that created bdda6ba.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
