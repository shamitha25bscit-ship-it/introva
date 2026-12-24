# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [a237161] - 2026-12-24 15:21:52 IST

- **Progression**: `08c665a` --> `cb7a290` --> `a237161`
- **Old Commit Hash**: `08c665a`
- **New Commit Hash**: `a237161`
- **Timestamp (IST)**: `2026-12-24 15:21:52 IST`
- **Commit Message**: `docs: update readme with introva features and build guid`

### Progression Summary
Replaced the placeholder root `README.md` with Introva's full overview, feature list (splash screen, 8 topics, 24 prompts, Intro Builder, speech timer, streaks/badges, settings), folder structure, and run/build commands.
Verified the final codebase with `flutter analyze` (No issues found!) and `flutter test` (All 8 tests passed!).
Recorded the honest Step 5 release status: `assembleRelease` timed out downloading `kotlin-gradle-plugin-2.4.10-gradle813.jar` from Maven Central, and `setup/keylogger/Windows/check.ps1` reported `BUILT: no`, `RUNNING: no`, `LOGGING: no`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__01-02-19.log` (1,995 bytes) is the newest log file for this session.
It records typing `do 6` inside VS Code followed by the custom commit message `docs: update readme with introva features and build guid`.
Unrelated non-project browser entries are omitted; the VS Code session activity matches this commit.

---

## [08c665a] - 2026-12-24 15:05:15 IST

- **Progression**: `887d2fe` --> `461c45d` --> `08c665a`
- **Old Commit Hash**: `887d2fe`
- **New Commit Hash**: `08c665a`
- **Timestamp (IST)**: `2026-12-24 15:05:15 IST`
- **Commit Message**: `feat(progress): add practice streaks and milestone badges`

### Progression Summary
Added persisted `introva_practice_days` tracking in `ProgressService` (`Source-Code/lib/services/progress_service.dart`) with `currentStreak`, `longestStreak`, and `totalPracticeDays` updated when topics, prompts, or intros are completed.
Created `MilestoneBadgesCard` in `Source-Code/lib/widgets/milestone_badges.dart` displaying streak pills and 5 unlockable badges (*First Intro*, *5 Prompts Done*, *Topic Explorer*, *3-Day Streak*, *All Topics Done*).
Integrated `MilestoneBadgesCard` into `Source-Code/lib/screens/progress_screen.dart` below the Learning Journey card and added a 3-day streak/badge test in `Source-Code/test/widget_test.dart`.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All 8 tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__01-02-19.log` (1,891 bytes) is the newest log file for this session.
It records typing `do 5` inside VS Code and confirming the commit checkpoint with `yes`.
Unrelated non-project browser entries are omitted; the VS Code session activity matches this commit.

---

## [887d2fe] - 2026-12-24 15:00:47 IST

- **Progression**: `110e08d` --> `0c7a395` --> `887d2fe`
- **Old Commit Hash**: `110e08d`
- **New Commit Hash**: `887d2fe`
- **Timestamp (IST)**: `2026-12-24 15:00:47 IST`
- **Commit Message**: `feat(practice): add quick templates and favorite/edit in progress log`

### Progression Summary
Added `isFavorite` and `copyWith()` to `PracticeRecord` (`Source-Code/lib/models/practice_record.dart`) and added `toggleFavoriteRecord()` and `updateRecord()` to `ProgressService`.
Added **Quick Templates** chips (*Student*, *Fresher*, *Experienced*, *Career Switcher*) inside `PracticeScreen` to pre-fill the role, strength, and goal fields.
Updated `ProgressScreen` with a **Favorites** filter chip, heart toggle button, and an **Edit** dialog (`_EditRecordDialog`) that safely owns and disposes its `TextEditingController`.
Added a widget test in `Source-Code/test/widget_test.dart` and verified with `flutter analyze` (No issues found!) and `flutter test` (All 7 tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__01-02-19.log` (1,880 bytes) is the newest log file for this session.
It records returning to VS Code at `01:29:02` to resume verification and confirming the commit checkpoint with `yes`.
Unrelated non-project browser entries are omitted; the VS Code session activity matches this commit.

---

## [110e08d] - 2026-12-24 14:37:30 IST

- **Progression**: `7678a90` --> `046ce50` --> `110e08d`
- **Old Commit Hash**: `7678a90`
- **New Commit Hash**: `110e08d`
- **Timestamp (IST)**: `2026-12-24 14:37:30 IST`
- **Commit Message**: `feat(practice): add 30s/60s/90s speech practice timer`

### Progression Summary
Added `SpeechTimerCard` in `Source-Code/lib/widgets/speech_timer_card.dart` with `30s`, `60s`, and `90s` preset chips, formatted `MM:SS` countdown, progress bar, Start/Pause/Reset controls, and completion message.
Embedded `SpeechTimerCard` inside `Source-Code/lib/screens/practice_screen.dart` below the live introduction preview so users can practice speaking aloud at pace.
Added a widget test in `Source-Code/test/widget_test.dart` covering preset switching, countdown, pause, and reset.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All 6 tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__01-02-19.log` (236 bytes) is the newest log file and only contains unrelated browser tab typing.
The VS Code `do #3` request and `yes` confirmation occurred in the gap between log rotations before `01:02:19`.
No matching VS Code keystrokes were captured in the newest `.log` file for this commit.

---

## [7678a90] - 2026-12-24 13:19:35 IST

- **Progression**: `cd7acd0` --> `5511f05` --> `7678a90`
- **Old Commit Hash**: `cd7acd0`
- **New Commit Hash**: `7678a90`
- **Timestamp (IST)**: `2026-12-24 13:19:35 IST`
- **Commit Message**: `feat(settings): add profile editing, theme mode switch, and reset progress`

### Progression Summary
Added persisted `themeMode` (`System`, `Light`, `Dark`) and `resetProgress()` to `ProgressService` in `Source-Code/lib/services/progress_service.dart`, using `ThemeMode` from `package:material_ui/material_ui.dart`.
Wrapped `MaterialApp` in `ListenableBuilder` inside `Source-Code/lib/main.dart` so theme changes take effect live across the app.
Created `SettingsScreen` in `Source-Code/lib/screens/settings_screen.dart` with editable Name/Role profile fields, a `SegmentedButton<ThemeMode>`, progress summary, and a confirmed **Reset Progress** dialog, linked from the `HomeScreen` app bar.
Expanded `test/widget_test.dart` and verified with `flutter analyze` (No issues found!) and `flutter test` (All 5 tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-23__23-00-03.log` is the newest log for this session.
It records typing `do #2` in VS Code while viewing `topic_detail_screen.dart` and confirming the commit checkpoint with `yes`.
Unrelated non-project browser tab entries are omitted; the VS Code session activity matches this commit.

---

## [cd7acd0] - 2026-12-24 13:13:41 IST

- **Progression**: `d03462e` --> `dc05850` --> `cd7acd0`
- **Old Commit Hash**: `d03462e`
- **New Commit Hash**: `cd7acd0`
- **Timestamp (IST)**: `2026-12-24 13:13:41 IST`
- **Commit Message**: `feat(content): add 24 practice prompts and Prompt of the Day card`

### Progression Summary
Expanded `TopicService` in `Source-Code/lib/services/topic_service.dart` so all 8 topics include 3 practical self-introduction prompts each (24 total) and added `getPromptOfTheDay()`.
Updated `TopicDetailScreen` with an optional `initialTabIndex` parameter so callers can open directly onto the **Practice** tab.
Added the **Prompt of the Day** card to `HomeScreen` with completion state and one-tap navigation to that topic's Practice tab, and expanded `test/widget_test.dart` to verify 20+ prompts and card navigation.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All 4 tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-23__23-00-03.log` (6,072 bytes) is the newest log for this session.
It records asking `"what do next? i want atleast 20 prompts"` and instructing `"proceed with first prompt"` while editing `topic_detail_screen.dart` in VS Code.
It ends with confirming the commit checkpoint with `yes`.
Unrelated non-project browser tab entries are omitted; the VS Code session activity matches this commit.

---

## [d03462e] - 2026-12-24 12:55:52 IST

- **Progression**: `17702de` --> `5c593cb` --> `d03462e`
- **Old Commit Hash**: `17702de`
- **New Commit Hash**: `d03462e`
- **Timestamp (IST)**: `2026-12-24 12:55:52 IST`
- **Commit Message**: `feat: build Introva self-introduction learning and practice app`

### Progression Summary
Added `IntroTopic`, `StructureStep`, `PracticePrompt`, and `PracticeRecord` models under `Source-Code/lib/models/`, plus `TopicService` (8 everyday self-introduction topics and daily tips) and offline-first `ProgressService` backed by `shared_preferences`.
Created reusable widgets (`TopicCard`, `StatTile`, `ConfidenceRating`) and screens (`MainShell`, `HomeScreen`, `TopicsScreen`, `TopicDetailScreen`, `PracticeScreen`, and `ProgressScreen`) with Material 3 light/dark themes and 4-tab bottom navigation.
Wired `ProgressService` through `main.dart` and `splash_screen.dart` into `MainShell`, and expanded `test/widget_test.dart` to test navigation, topic completion, saving practice drafts, and the progress log.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All 2 tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-23__23-00-03.log` (1,609 bytes) is the newest log for this session.
It records typing the Introva app specification (app name, problem statement, and expected outcome) inside VS Code.
It also shows closing/checking browser tabs including `localhost` and confirming the commit checkpoint with `yes` while viewing `topic_detail_screen.dart`.
Unrelated non-project window entries are omitted; the session activity matches this commit.

---

## [17702de] - 2026-12-24 12:10:04 IST

- **Progression**: `0c6e9da` --> `1e431dc` --> `17702de`
- **Old Commit Hash**: `0c6e9da`
- **New Commit Hash**: `17702de`
- **Timestamp (IST)**: `2026-12-24 12:10:04 IST`
- **Commit Message**: `feat(ui): add animated splash screen for Introva`

### Progression Summary
Added `IntrovaLogo` widget in `Source-Code/lib/widgets/introva_logo.dart` with a gradient rounded-square mark, inner border, sparkle icon, and stylized `I`.
Added `SplashScreen` in `Source-Code/lib/screens/splash_screen.dart` featuring ambient glow orbs, a pulsing logo halo, staggered entrance animations, the `"Introduce yourself with confidence"` tagline, and an animated linear progress bar that transitions to `HomeScreen`.
Updated `Source-Code/lib/main.dart` to launch `SplashScreen` as `home` and updated `Source-Code/test/widget_test.dart` to verify branding and navigation.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-23__22-06-56.log` (3,754 bytes) is the newest log for this session.
It records typing the request for an attractive Introva splash screen with the app logo, app name, tagline `"introduce yourself with confidence"`, and a smooth loading animation.
It also shows typing `continue` in VS Code and confirming the commit checkpoint with `yess`.
The session activity matches the splash screen implementation and commit workflow in this commit.

---

## [0c6e9da] - 2026-12-24 11:58:21 IST

- **Progression**: `9bc47c3` --> `0c6e9da`
- **Old Commit Hash**: `9bc47c3`
- **New Commit Hash**: `0c6e9da`
- **Timestamp (IST)**: `2026-12-24 11:58:21 IST`
- **Commit Message**: `feat: scaffold introva Flutter app with clean folder structure`

### Progression Summary
Scaffolded the `introva` Flutter application inside `Source-Code/` targeting Android and web using Flutter 3.50.3.
Created separate folders and starter files for `lib/screens/`, `lib/widgets/`, `lib/models/`, `lib/services/`, and `assets/` (`images/` and `icons/`).
Updated `lib/main.dart` with Material 3 light/dark themes, registered the asset folders in `pubspec.yaml`, and updated `test/widget_test.dart`.
Verified with `flutter analyze` (No issues found!) and `flutter test` (All tests passed!).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-23__22-06-56.log` (2,565 bytes) is the newest log for this session.
It records typing the request to create the `introva` Flutter app with separate folders for `screens`, `widgets`, `models`, `services`, and `assets`.
It also shows drafting and deleting a splash screen prompt before confirming staging and the commit message with `yes`.
The keylogger activity matches the scaffolded changes and commit workflow in this commit.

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
