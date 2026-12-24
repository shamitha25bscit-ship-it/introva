import 'package:introva/models/intro_topic.dart';
import 'package:introva/screens/settings_screen.dart';
import 'package:introva/screens/topic_detail_screen.dart';
import 'package:introva/services/progress_service.dart';
import 'package:introva/services/topic_service.dart';
import 'package:introva/widgets/stat_tile.dart';
import 'package:introva/widgets/topic_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.topics,
    required this.progressService,
    required this.onNavigateTab,
  });

  final List<IntroTopic> topics;
  final ProgressService progressService;
  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final tip = const TopicService().getDailyTip();
    final promptOfTheDay = const TopicService().getPromptOfTheDay();

    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final overall = progressService.getOverallProgress(topics);
        final percent = (overall * 100).round();
        final completedTopics = progressService.totalCompletedTopics;
        final totalPrompts = progressService.countTotalPrompts(topics);
        final completedPrompts = progressService.totalCompletedPrompts;
        final greetingName = progressService.userName.isNotEmpty
            ? ', ${progressService.userName}'
            : '';

        final suggested = topics
            .where((t) => !progressService.isTopicCompleted(t.id))
            .take(3)
            .toList();
        final featured =
            suggested.isNotEmpty ? suggested : topics.take(3).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Introva',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            actions: [
              IconButton(
                onPressed: () => onNavigateTab(3),
                tooltip: 'View progress',
                icon: const Icon(Icons.insights_outlined),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          SettingsScreen(progressService: progressService),
                    ),
                  );
                },
                tooltip: 'Profile & Settings',
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF4F46E5),
                      Color(0xFF7C3AED),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome$greetingName 👋',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Build confident, natural self-introductions for every situation.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.88),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overall progress · $percent%',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: overall,
                                  minHeight: 8,
                                  backgroundColor:
                                      Colors.white.withValues(alpha: 0.24),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                    Color(0xFF67E8F9),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        FilledButton.tonalIcon(
                          onPressed: () => onNavigateTab(2),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF4F46E5),
                          ),
                          icon: const Icon(Icons.edit_note_rounded, size: 20),
                          label: const Text('Practice'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: StatTile(
                      label: 'Topics done',
                      value: '$completedTopics/${topics.length}',
                      icon: Icons.menu_book_rounded,
                      accent: const Color(0xFF6366F1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatTile(
                      label: 'Prompts',
                      value: '$completedPrompts/$totalPrompts',
                      icon: Icons.task_alt_rounded,
                      accent: const Color(0xFF10B981),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatTile(
                      label: 'Saved',
                      value: '${progressService.records.length}',
                      icon: Icons.bookmark_outline_rounded,
                      accent: const Color(0xFFF59E0B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      color: colorScheme.onSecondaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily Confidence Tip',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSecondaryContainer,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            tip,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Builder(
                builder: (context) {
                  final podTopic = promptOfTheDay.topic;
                  final podPrompt = promptOfTheDay.prompt;
                  final podDone =
                      progressService.isPromptCompleted(podPrompt.id);
                  final accent = Color(podTopic.colorValue);

                  return Card(
                    elevation: 0,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(
                        color: podDone
                            ? Colors.green.withValues(alpha: 0.5)
                            : accent.withValues(alpha: 0.45),
                      ),
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => TopicDetailScreen(
                              topic: podTopic,
                              progressService: progressService,
                              initialTabIndex: 1,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.today_rounded,
                                  size: 18,
                                  color: podDone ? Colors.green : accent,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Prompt of the Day',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: podDone ? Colors.green : accent,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: (podDone ? Colors.green : accent)
                                        .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    podDone ? 'Completed' : podTopic.title,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: podDone ? Colors.green : accent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              podPrompt.question,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  'Practice now',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                  color: colorScheme.primary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    suggested.isNotEmpty
                        ? 'Continue Learning'
                        : 'Review Topics',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    child: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              for (final topic in featured) ...[
                TopicCard(
                  topic: topic,
                  progress: progressService.getTopicProgress(topic),
                  isCompleted: progressService.isTopicCompleted(topic.id),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TopicDetailScreen(
                          topic: topic,
                          progressService: progressService,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        );
      },
    );
  }
}
