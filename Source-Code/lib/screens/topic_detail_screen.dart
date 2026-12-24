import 'package:flutter/services.dart';
import 'package:introva/models/intro_topic.dart';
import 'package:introva/screens/practice_screen.dart';
import 'package:introva/services/progress_service.dart';
import 'package:introva/widgets/topic_card.dart';
import 'package:material_ui/material_ui.dart';

class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.progressService,
    this.initialTabIndex = 0,
  });

  final IntroTopic topic;
  final ProgressService progressService;
  final int initialTabIndex;

  Future<void> _copyExample(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: topic.exampleIntro));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Example introduction copied!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = Color(topic.colorValue);

    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final isCompleted = progressService.isTopicCompleted(topic.id);

        return DefaultTabController(
          length: 2,
          initialIndex: initialTabIndex.clamp(0, 1),
          child: Scaffold(
            appBar: AppBar(
              title: Text(topic.title),
              bottom: const TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.menu_book_outlined), text: 'Learn'),
                  Tab(icon: Icon(Icons.edit_note_rounded), text: 'Practice'),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () =>
                      progressService.toggleTopicComplete(topic.id),
                  tooltip: isCompleted ? 'Mark incomplete' : 'Mark complete',
                  icon: Icon(
                    isCompleted
                        ? Icons.check_circle_rounded
                        : Icons.check_circle_outline_rounded,
                    color: isCompleted ? Colors.green : null,
                  ),
                ),
              ],
            ),
            body: TabBarView(
              children: [
                _LearnTab(
                  topic: topic,
                  accent: accent,
                  isCompleted: isCompleted,
                  onCopyExample: () => _copyExample(context),
                  onToggleComplete: () =>
                      progressService.toggleTopicComplete(topic.id),
                ),
                _PracticeTab(
                  topic: topic,
                  accent: accent,
                  progressService: progressService,
                  onOpenBuilder: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PracticeScreen(
                          topics: [topic],
                          progressService: progressService,
                          initialTopic: topic,
                          standalone: true,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            bottomNavigationBar: SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  border: Border(
                    top: BorderSide(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                child: FilledButton.icon(
                  onPressed: () =>
                      progressService.toggleTopicComplete(topic.id),
                  style: FilledButton.styleFrom(
                    backgroundColor: isCompleted ? Colors.green : accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: Icon(
                    isCompleted
                        ? Icons.check_circle_rounded
                        : Icons.flag_outlined,
                  ),
                  label: Text(
                    isCompleted ? 'Completed' : 'Mark Topic as Complete',
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LearnTab extends StatelessWidget {
  const _LearnTab({
    required this.topic,
    required this.accent,
    required this.isCompleted,
    required this.onCopyExample,
    required this.onToggleComplete,
  });

  final IntroTopic topic;
  final Color accent;
  final bool isCompleted;
  final VoidCallback onCopyExample;
  final VoidCallback onToggleComplete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  topicIconForKey(topic.iconKey),
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${topic.category} · ${topic.difficulty} · ${topic.durationMinutes} min',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      topic.subtitle,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Why It Matters',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          topic.whyItMatters,
          style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
        ),
        const SizedBox(height: 22),
        Text(
          'Simple Structure',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        for (final step in topic.structureSteps) ...[
          Card(
            elevation: 0,
            color: colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.55),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(step.prompt, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '"${step.example}"',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 12),
        Text(
          'Key Tips',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        for (final tip in topic.keyTips)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_outline_rounded,
                    size: 18, color: accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(tip, style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          color: colorScheme.primaryContainer.withValues(alpha: 0.45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Example Introduction',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: onCopyExample,
                      tooltip: 'Copy example',
                      icon: const Icon(Icons.copy_rounded, size: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  topic.exampleIntro,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PracticeTab extends StatelessWidget {
  const _PracticeTab({
    required this.topic,
    required this.accent,
    required this.progressService,
    required this.onOpenBuilder,
  });

  final IntroTopic topic;
  final Color accent;
  final ProgressService progressService;
  final VoidCallback onOpenBuilder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Card(
          elevation: 0,
          color: accent.withValues(alpha: 0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.auto_awesome_rounded, color: accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ready to write your own version and save it to your log?',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: onOpenBuilder,
                  style: FilledButton.styleFrom(backgroundColor: accent),
                  child: const Text('Build'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Practice Prompts',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        for (final prompt in topic.practicePrompts) ...[
          Builder(
            builder: (context) {
              final done = progressService.isPromptCompleted(prompt.id);
              return Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: done
                        ? Colors.green.withValues(alpha: 0.55)
                        : colorScheme.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              prompt.question,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Checkbox(
                            value: done,
                            activeColor: Colors.green,
                            onChanged: (_) => progressService
                                .togglePromptComplete(topic, prompt.id),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Hint: ${prompt.hint}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Self-check:',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      for (final item in prompt.checklist)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.radio_button_unchecked_rounded,
                                size: 14,
                                color: accent,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
