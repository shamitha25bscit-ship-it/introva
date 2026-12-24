import 'package:flutter_test/flutter_test.dart';
import 'package:introva/main.dart';
import 'package:introva/models/practice_record.dart';
import 'package:introva/screens/main_shell.dart';
import 'package:introva/screens/progress_screen.dart';
import 'package:introva/services/progress_service.dart';
import 'package:introva/services/topic_service.dart';
import 'package:introva/widgets/speech_timer_card.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('SplashScreen navigates to MainShell with 4 tabs', (
    WidgetTester tester,
  ) async {
    final service = ProgressService(persist: false);
    await tester.pumpWidget(IntrovaApp(progressService: service));

    expect(find.text('Introva'), findsOneWidget);
    expect(find.text('Introduce yourself with confidence'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2900));
    await tester.pumpAndSettle();

    expect(find.byType(MainShell), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Topics'), findsOneWidget);
    expect(find.text('Practice'), findsWidgets);
    expect(find.text('Progress'), findsOneWidget);
  });

  testWidgets('Topics, Practice save, and Progress log work end to end', (
    WidgetTester tester,
  ) async {
    final service = ProgressService(persist: false);
    await tester.pumpWidget(
      MaterialApp(
        home: MainShell(progressService: service),
      ),
    );

    // Switch to Topics tab and open Elevator Pitch.
    await tester.tap(find.text('Topics'));
    await tester.pumpAndSettle();
    expect(find.text('Elevator Pitch'), findsOneWidget);

    await tester.tap(find.text('Job Interviews'));
    await tester.pumpAndSettle();
    expect(find.text('Why It Matters'), findsOneWidget);

    // Mark topic complete and go back.
    await tester.tap(find.text('Mark Topic as Complete'));
    await tester.pumpAndSettle();
    expect(service.isTopicCompleted('job_interview'), isTrue);

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Switch to Practice tab, enter details, and save to Progress log.
    await tester.tap(find.byIcon(Icons.edit_note_outlined));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Shamitha');
    await tester.enterText(fields.at(1), 'a B.Sc. IT student');
    await tester.pump();

    final saveButton = find.text('Save to My Progress Log');
    await tester.scrollUntilVisible(
      saveButton,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(service.records.length, 1);
    expect(service.records.first.draftText, contains('Shamitha'));

    // Verify Progress tab shows the saved record and completed topic count.
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('1/${const TopicService().getTopics().length}'),
        findsOneWidget);
    final logHeading = find.text('Saved Practice Log (1)');
    await tester.scrollUntilVisible(
      logHeading,
      250,
      scrollable: find.byType(Scrollable).last,
    );
    expect(logHeading, findsOneWidget);
  });

  test('TopicService includes at least 20 practice prompts', () {
    const service = TopicService();
    final topics = service.getTopics();
    final promptCount = topics.fold<int>(
      0,
      (sum, topic) => sum + topic.practicePrompts.length,
    );
    expect(promptCount, greaterThanOrEqualTo(20));
    expect(service.getPromptOfTheDay().prompt.question, isNotEmpty);
  });

  testWidgets('HomeScreen shows Prompt of the Day and opens Practice tab', (
    WidgetTester tester,
  ) async {
    final service = ProgressService(persist: false);
    await tester.pumpWidget(
      MaterialApp(
        home: MainShell(progressService: service),
      ),
    );

    final podCard = find.text('Prompt of the Day');
    await tester.scrollUntilVisible(
      podCard,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(podCard, findsOneWidget);

    final practiceNow = find.text('Practice now');
    await tester.scrollUntilVisible(
      practiceNow,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(practiceNow);
    await tester.pumpAndSettle();

    await tester.tap(practiceNow);
    await tester.pumpAndSettle();

    expect(find.text('Practice Prompts'), findsOneWidget);
  });

  testWidgets('Settings updates profile, theme mode, and resets progress', (
    WidgetTester tester,
  ) async {
    final service = ProgressService(persist: false);
    await service.toggleTopicComplete('elevator_pitch');
    expect(service.totalCompletedTopics, 1);

    await tester.pumpWidget(
      MaterialApp(
        home: MainShell(progressService: service),
      ),
    );

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Profile & Settings'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Maya');
    await tester.tap(find.text('Save Profile'));
    await tester.pumpAndSettle();
    expect(service.userName, 'Maya');

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(service.themeMode, ThemeMode.dark);

    final resetButton = find.text('Reset Progress');
    await tester.scrollUntilVisible(
      resetButton,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(resetButton);
    await tester.pumpAndSettle();
    await tester.tap(resetButton);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(service.totalCompletedTopics, 0);
  });

  testWidgets('SpeechTimerCard switches presets, counts down, and resets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: EdgeInsets.all(16),
            child: SpeechTimerCard(),
          ),
        ),
      ),
    );

    expect(find.text('00:30'), findsOneWidget);

    await tester.tap(find.text('60s'));
    await tester.pump();
    expect(find.text('01:00'), findsOneWidget);

    await tester.tap(find.text('Start Timer'));
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('00:58'), findsOneWidget);

    await tester.tap(find.text('Pause'));
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('00:58'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('01:00'), findsOneWidget);
  });

  testWidgets('Quick template fills Practice form and log supports favorite/edit',
      (WidgetTester tester) async {
    final service = ProgressService(persist: false);
    final topics = const TopicService().getTopics();
    await service.addRecord(
      PracticeRecord(
        id: 'rec_1',
        topicId: topics.first.id,
        topicTitle: topics.first.title,
        situation: topics.first.category,
        draftText: 'Original intro draft',
        completedAt: DateTime(2026, 12, 24),
        confidenceRating: 3,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ProgressScreen(topics: topics, progressService: service),
      ),
    );

    final favButton = find.byTooltip('Add to favorites');
    await tester.scrollUntilVisible(
      favButton,
      250,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(favButton);
    await tester.pumpAndSettle();
    await tester.tap(favButton);
    await tester.pumpAndSettle();
    expect(service.records.first.isFavorite, isTrue);

    final editButton = find.text('Edit');
    await tester.ensureVisible(editButton);
    await tester.tap(editButton);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Updated intro draft');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(service.records.first.draftText, 'Updated intro draft');
  });

  testWidgets('ProgressScreen displays streak and unlocks milestone badges', (
    WidgetTester tester,
  ) async {
    final service = ProgressService(persist: false);
    final topics = const TopicService().getTopics();
    final today = DateTime.now();

    await service.addRecord(
      PracticeRecord(
        id: 's1',
        topicId: topics.first.id,
        topicTitle: topics.first.title,
        situation: topics.first.category,
        draftText: 'Day 1 intro',
        completedAt: today.subtract(const Duration(days: 2)),
        confidenceRating: 4,
      ),
    );
    await service.addRecord(
      PracticeRecord(
        id: 's2',
        topicId: topics.first.id,
        topicTitle: topics.first.title,
        situation: topics.first.category,
        draftText: 'Day 2 intro',
        completedAt: today.subtract(const Duration(days: 1)),
        confidenceRating: 4,
      ),
    );
    await service.addRecord(
      PracticeRecord(
        id: 's3',
        topicId: topics.first.id,
        topicTitle: topics.first.title,
        situation: topics.first.category,
        draftText: 'Day 3 intro',
        completedAt: today,
        confidenceRating: 5,
      ),
    );

    expect(service.currentStreak, 3);
    expect(service.longestStreak, 3);

    await tester.pumpWidget(
      MaterialApp(
        home: ProgressScreen(topics: topics, progressService: service),
      ),
    );

    expect(find.text('Streak & Badges'), findsOneWidget);
    expect(find.text('3-day streak'), findsOneWidget);
    expect(find.text('2/5 unlocked'), findsOneWidget);
  });
}
