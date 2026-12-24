import 'package:introva/services/progress_service.dart';
import 'package:material_ui/material_ui.dart';

class _BadgeSpec {
  const _BadgeSpec({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.unlocked,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool unlocked;
}

class MilestoneBadgesCard extends StatelessWidget {
  const MilestoneBadgesCard({
    super.key,
    required this.progressService,
    required this.totalTopics,
  });

  final ProgressService progressService;
  final int totalTopics;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentStreak = progressService.currentStreak;
    final longestStreak = progressService.longestStreak;

    final badges = [
      _BadgeSpec(
        title: 'First Intro',
        subtitle: 'Save 1 practice intro',
        icon: Icons.edit_note_rounded,
        color: const Color(0xFF6366F1),
        unlocked: progressService.records.isNotEmpty,
      ),
      _BadgeSpec(
        title: '5 Prompts Done',
        subtitle: 'Complete 5 prompts',
        icon: Icons.task_alt_rounded,
        color: const Color(0xFF10B981),
        unlocked: progressService.totalCompletedPrompts >= 5,
      ),
      _BadgeSpec(
        title: 'Topic Explorer',
        subtitle: 'Complete 3 topics',
        icon: Icons.explore_outlined,
        color: const Color(0xFF0EA5E9),
        unlocked: progressService.totalCompletedTopics >= 3,
      ),
      _BadgeSpec(
        title: '3-Day Streak',
        subtitle: 'Practice 3 days in a row',
        icon: Icons.local_fire_department_rounded,
        color: const Color(0xFFF97316),
        unlocked: longestStreak >= 3,
      ),
      _BadgeSpec(
        title: 'All Topics Done',
        subtitle: 'Finish all $totalTopics topics',
        icon: Icons.workspace_premium_rounded,
        color: const Color(0xFFF59E0B),
        unlocked: totalTopics > 0 &&
            progressService.totalCompletedTopics >= totalTopics,
      ),
    ];

    final unlockedCount = badges.where((b) => b.unlocked).length;

    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.local_fire_department_rounded,
                  color: Color(0xFFF97316),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Streak & Badges',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                Text(
                  '$unlockedCount/${badges.length} unlocked',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StreakPill(
                  icon: Icons.bolt_rounded,
                  label: '$currentStreak-day streak',
                  color: const Color(0xFFF97316),
                ),
                _StreakPill(
                  icon: Icons.emoji_events_outlined,
                  label: 'Best: $longestStreak ${longestStreak == 1 ? 'day' : 'days'}',
                  color: const Color(0xFFF59E0B),
                ),
                _StreakPill(
                  icon: Icons.calendar_today_outlined,
                  label:
                      '${progressService.totalPracticeDays} active ${progressService.totalPracticeDays == 1 ? 'day' : 'days'}',
                  color: const Color(0xFF0EA5E9),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final badge in badges)
                  Container(
                    width: 148,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: badge.unlocked
                          ? badge.color.withValues(alpha: 0.12)
                          : colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: badge.unlocked
                            ? badge.color.withValues(alpha: 0.45)
                            : colorScheme.outlineVariant.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              badge.icon,
                              size: 20,
                              color: badge.unlocked
                                  ? badge.color
                                  : colorScheme.onSurfaceVariant
                                      .withValues(alpha: 0.55),
                            ),
                            const Spacer(),
                            Icon(
                              badge.unlocked
                                  ? Icons.check_circle_rounded
                                  : Icons.lock_outline_rounded,
                              size: 14,
                              color: badge.unlocked
                                  ? badge.color
                                  : colorScheme.onSurfaceVariant
                                      .withValues(alpha: 0.55),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          badge.title,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: badge.unlocked
                                ? colorScheme.onSurface
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          badge.subtitle,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StreakPill extends StatelessWidget {
  const _StreakPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
