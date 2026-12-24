import 'package:flutter/services.dart';
import 'package:introva/models/intro_topic.dart';
import 'package:introva/models/practice_record.dart';
import 'package:introva/services/progress_service.dart';
import 'package:introva/widgets/confidence_rating.dart';
import 'package:introva/widgets/milestone_badges.dart';
import 'package:introva/widgets/stat_tile.dart';
import 'package:material_ui/material_ui.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({
    super.key,
    required this.topics,
    required this.progressService,
  });

  final List<IntroTopic> topics;
  final ProgressService progressService;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  bool _favoritesOnly = false;

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final m = months[(date.month - 1).clamp(0, 11)];
    return '$m ${date.day}, ${date.year}';
  }

  Future<void> _copyRecord(BuildContext context, PracticeRecord record) async {
    await Clipboard.setData(ClipboardData(text: record.draftText));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved introduction copied!')),
    );
  }

  Future<void> _editRecord(
    BuildContext context,
    PracticeRecord record,
  ) async {
    final result = await showDialog<({String text, int rating})>(
      context: context,
      builder: (context) => _EditRecordDialog(record: record),
    );

    if (result != null && result.text.isNotEmpty) {
      await widget.progressService.updateRecord(
        recordId: record.id,
        draftText: result.text,
        confidenceRating: result.rating,
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Saved introduction updated!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final topics = widget.topics;
    final progressService = widget.progressService;

    return ListenableBuilder(
      listenable: progressService,
      builder: (context, _) {
        final overall = progressService.getOverallProgress(topics);
        final percent = (overall * 100).round();
        final avgConfidence = progressService.averageConfidence;
        final allRecords = progressService.records;
        final records = _favoritesOnly
            ? allRecords.where((r) => r.isFavorite).toList()
            : allRecords;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'My Progress',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Card(
                elevation: 0,
                color: colorScheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.55),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Learning Journey',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '$percent%',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: overall,
                          minHeight: 10,
                          backgroundColor: colorScheme.surfaceContainerHighest,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: StatTile(
                              label: 'Topics completed',
                              value:
                                  '${progressService.totalCompletedTopics}/${topics.length}',
                              icon: Icons.check_circle_outline_rounded,
                              accent: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: StatTile(
                              label: 'Avg confidence',
                              value: avgConfidence > 0
                                  ? '${avgConfidence.toStringAsFixed(1)}/5'
                                  : '--',
                              icon: Icons.star_rounded,
                              accent: const Color(0xFFF59E0B),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              MilestoneBadgesCard(
                progressService: progressService,
                totalTopics: topics.length,
              ),
              const SizedBox(height: 22),
              Text(
                'Topic Checklist',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 0,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.55),
                  ),
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < topics.length; i++) ...[
                      CheckboxListTile(
                        value: progressService.isTopicCompleted(topics[i].id),
                        activeColor: Colors.green,
                        onChanged: (_) => progressService
                            .toggleTopicComplete(topics[i].id),
                        title: Text(
                          topics[i].title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(topics[i].category),
                      ),
                      if (i < topics.length - 1)
                        Divider(
                          height: 1,
                          color: colorScheme.outlineVariant
                              .withValues(alpha: 0.45),
                        ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Saved Practice Log (${allRecords.length})',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (allRecords.isNotEmpty)
                    FilterChip(
                      label: const Text('Favorites'),
                      selected: _favoritesOnly,
                      avatar: Icon(
                        _favoritesOnly
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 16,
                      ),
                      onSelected: (value) =>
                          setState(() => _favoritesOnly = value),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (records.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _favoritesOnly
                            ? Icons.favorite_border_rounded
                            : Icons.edit_note_rounded,
                        size: 40,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _favoritesOnly
                            ? 'No favorite introductions yet.'
                            : 'No saved introductions yet.',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _favoritesOnly
                            ? 'Tap the heart icon on any saved intro to pin it here.'
                            : 'Use the Practice tab to build and record your first self-introduction.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else
                for (final record in records) ...[
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: record.isFavorite
                            ? Colors.pink.withValues(alpha: 0.5)
                            : colorScheme.outlineVariant.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  record.topicTitle,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                tooltip: record.isFavorite
                                    ? 'Remove from favorites'
                                    : 'Add to favorites',
                                onPressed: () => progressService
                                    .toggleFavoriteRecord(record.id),
                                icon: Icon(
                                  record.isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  color: record.isFavorite
                                      ? Colors.pink
                                      : colorScheme.onSurfaceVariant,
                                  size: 20,
                                ),
                              ),
                              Text(
                                _formatDate(record.completedAt),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              for (var i = 1; i <= 5; i++)
                                Icon(
                                  i <= record.confidenceRating
                                      ? Icons.star_rounded
                                      : Icons.star_outline_rounded,
                                  size: 16,
                                  color: i <= record.confidenceRating
                                      ? const Color(0xFFF59E0B)
                                      : colorScheme.onSurfaceVariant,
                                ),
                              const SizedBox(width: 8),
                              Text(
                                record.situation,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            record.draftText,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(height: 1.45),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            alignment: WrapAlignment.end,
                            spacing: 4,
                            children: [
                              TextButton.icon(
                                onPressed: () => _editRecord(context, record),
                                icon: const Icon(Icons.edit_outlined, size: 16),
                                label: const Text('Edit'),
                              ),
                              TextButton.icon(
                                onPressed: () => _copyRecord(context, record),
                                icon: const Icon(Icons.copy_rounded, size: 16),
                                label: const Text('Copy'),
                              ),
                              TextButton.icon(
                                onPressed: () =>
                                    progressService.deleteRecord(record.id),
                                style: TextButton.styleFrom(
                                  foregroundColor: colorScheme.error,
                                ),
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  size: 16,
                                ),
                                label: const Text('Delete'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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

class _EditRecordDialog extends StatefulWidget {
  const _EditRecordDialog({required this.record});

  final PracticeRecord record;

  @override
  State<_EditRecordDialog> createState() => _EditRecordDialogState();
}

class _EditRecordDialogState extends State<_EditRecordDialog> {
  late final TextEditingController _controller;
  late int _rating;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.record.draftText);
    _rating = widget.record.confidenceRating;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit ${widget.record.topicTitle}'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Introduction text',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Confidence',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            ConfidenceRating(
              rating: _rating,
              onChanged: (value) => setState(() => _rating = value),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop((
            text: _controller.text.trim(),
            rating: _rating,
          )),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
