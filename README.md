# Introva

> **Introduce yourself with confidence.**

Introva is an offline-first **Flutter** mobile and web application that helps people improve their knowledge of professional self-introduction and apply it confidently in everyday situations.

---

## Features

- **Animated Splash Screen** — custom gradient `IntrovaLogo`, pulsing halo, tagline, and smooth progress animation leading into the main app.
- **8 Topic-Based Learning Guides** — *Elevator Pitch*, *Job Interviews*, *Networking Events*, *First Day at Work*, *Team Meetings & Standups*, *Emails & LinkedIn*, *Presentation Openers*, and *Campus & Classroom*.
- **24 Practice Prompts** — 3 practical prompts per topic with hints, self-check lists, and completion checkboxes.
- **Prompt of the Day & Daily Tip** — featured on the Home dashboard with one-tap navigation to the topic's Practice tab.
- **Interactive Intro Builder (`Practice` tab)** — Quick Templates (*Student*, *Fresher*, *Experienced*, *Career Switcher*), live introduction preview, copy-to-clipboard, confidence star rating, and a built-in **30s / 60s / 90s Speech Practice Timer**.
- **Offline Progress & Practice Log (`Progress` tab)** — powered by `shared_preferences` with overall progress bar, topic checklist, **Favorites** filter, **Edit** dialog, and **Practice Streaks & Milestone Badges** (*First Intro*, *5 Prompts Done*, *Topic Explorer*, *3-Day Streak*, *All Topics Done*).
- **Profile & Settings** — edit saved name/role, switch between **System / Light / Dark** Material 3 themes, and reset progress with a confirmation dialog.

---

## Project Structure

```text
├── Source-Code/              # Flutter application (package: com.example.introva)
│   ├── assets/
│   │   ├── icons/
│   │   └── images/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/           # app_info, intro_topic, practice_record
│   │   ├── screens/          # splash, main_shell, home, topics, topic_detail, practice, progress, settings
│   │   ├── services/         # app_info_service, topic_service, progress_service
│   │   └── widgets/          # app_header_card, introva_logo, topic_card, stat_tile, confidence_rating, speech_timer_card, milestone_badges
│   └── test/
│       └── widget_test.dart
├── apk/                      # Local release artifacts (introva-1.0.0.apk / .aab, gitignored)
├── assets/screenshots/       # Development screenshots
├── setup/                    # Commit progression agent, skill, and keylogger tooling
└── CHANGELOG.md              # Commit-by-commit progression history
```

---

## Running & Building

All Flutter commands run from `Source-Code/`:

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter build apk --release
flutter build appbundle --release
```

## Verification

- `flutter analyze`: No issues found
- `flutter test`: 8/8 tests passed
- Package ID: `com.example.introva`
- Version: `1.0.0+1`
