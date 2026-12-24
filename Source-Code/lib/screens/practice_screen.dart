import 'package:flutter/services.dart';
import 'package:introva/models/intro_topic.dart';
import 'package:introva/models/practice_record.dart';
import 'package:introva/services/progress_service.dart';
import 'package:introva/widgets/confidence_rating.dart';
import 'package:introva/widgets/speech_timer_card.dart';
import 'package:material_ui/material_ui.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({
    super.key,
    required this.topics,
    required this.progressService,
    this.initialTopic,
    this.standalone = false,
  });

  final List<IntroTopic> topics;
  final ProgressService progressService;
  final IntroTopic? initialTopic;
  final bool standalone;

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _IntroTemplate {
  const _IntroTemplate({
    required this.label,
    required this.role,
    required this.strength,
    required this.goal,
  });

  final String label;
  final String role;
  final String strength;
  final String goal;
}

class _PracticeScreenState extends State<PracticeScreen> {
  static const List<_IntroTemplate> _templates = [
    _IntroTemplate(
      label: 'Student',
      role: 'a B.Sc. IT student',
      strength: 'building practical mobile apps and learning UI design',
      goal: 'gain hands-on experience through an internship and team projects',
    ),
    _IntroTemplate(
      label: 'Fresher',
      role: 'a recent computer science graduate',
      strength: 'writing clean Flutter code and solving user problems',
      goal: 'start my career with a supportive product engineering team',
    ),
    _IntroTemplate(
      label: 'Experienced',
      role: 'a software developer with 3+ years of experience',
      strength: 'delivering reliable mobile features and mentoring teammates',
      goal: 'take on larger product ownership and technical impact',
    ),
    _IntroTemplate(
      label: 'Career Switcher',
      role: 'a professional transitioning into software development',
      strength: 'bringing strong communication skills alongside new Flutter projects',
      goal: 'contribute to real products while growing quickly in tech',
    ),
  ];

  late IntroTopic _selectedTopic;
  final _nameController = TextEditingController();
  final _roleController = TextEditingController();
  final _strengthController = TextEditingController();
  final _goalController = TextEditingController();
  int _confidence = 3;

  void _applyTemplate(_IntroTemplate template) {
    setState(() {
      _roleController.text = template.role;
      _strengthController.text = template.strength;
      _goalController.text = template.goal;
    });
  }

  @override
  void initState() {
    super.initState();
    _selectedTopic = widget.initialTopic ?? widget.topics.first;
    _nameController.text = widget.progressService.userName;
    _roleController.text = widget.progressService.userRole;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    _strengthController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  String get _generatedIntro {
    final name = _nameController.text.trim();
    final role = _roleController.text.trim();
    final strength = _strengthController.text.trim();
    final goal = _goalController.text.trim();

    if (name.isEmpty && role.isEmpty && strength.isEmpty && goal.isEmpty) {
      return _selectedTopic.exampleIntro;
    }

    final parts = <String>[];
    if (name.isNotEmpty && role.isNotEmpty) {
      parts.add('Hi, I am $name, and I am $role.');
    } else if (name.isNotEmpty) {
      parts.add('Hi, I am $name.');
    } else if (role.isNotEmpty) {
      parts.add('Hi, I am $role.');
    }

    if (strength.isNotEmpty) {
      parts.add('I focus on $strength.');
    }

    if (goal.isNotEmpty) {
      parts.add('Right now, my goal is to $goal.');
    }

    return parts.join(' ');
  }

  Future<void> _copyIntro() async {
    await Clipboard.setData(ClipboardData(text: _generatedIntro));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Introduction copied to clipboard!')),
    );
  }

  Future<void> _saveRecord() async {
    final draft = _generatedIntro.trim();
    if (draft.isEmpty) return;

    await widget.progressService.updateProfile(
      name: _nameController.text,
      role: _roleController.text,
    );

    final record = PracticeRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      topicId: _selectedTopic.id,
      topicTitle: _selectedTopic.title,
      situation: _selectedTopic.category,
      draftText: draft,
      completedAt: DateTime.now(),
      confidenceRating: _confidence,
    );

    await widget.progressService.addRecord(record);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Saved "${_selectedTopic.title}" intro to your Progress log!',
        ),
      ),
    );

    if (widget.standalone) {
      Navigator.of(context).pop();
    } else {
      _strengthController.clear();
      _goalController.clear();
      setState(() => _confidence = 3);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasCustomText = _nameController.text.trim().isNotEmpty ||
        _roleController.text.trim().isNotEmpty ||
        _strengthController.text.trim().isNotEmpty ||
        _goalController.text.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Intro Builder',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Text(
            'Build a practical self-introduction step by step and record it in your progress log.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Quick Templates',
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final template in _templates)
                ActionChip(
                  avatar: const Icon(Icons.auto_fix_high_rounded, size: 16),
                  label: Text(template.label),
                  onPressed: () => _applyTemplate(template),
                ),
            ],
          ),
          const SizedBox(height: 16),
          if (widget.topics.length > 1) ...[
            DropdownButtonFormField<IntroTopic>(
              initialValue: _selectedTopic,
              decoration: InputDecoration(
                labelText: 'Choose a situation / topic',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                prefixIcon: const Icon(Icons.topic_outlined),
              ),
              items: widget.topics
                  .map(
                    (t) => DropdownMenuItem(
                      value: t,
                      child: Text(t.title),
                    ),
                  )
                  .toList(),
              onChanged: (topic) {
                if (topic != null) {
                  setState(() => _selectedTopic = topic);
                }
              },
            ),
            const SizedBox(height: 14),
          ],
          TextField(
            controller: _nameController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Your name',
              hintText: 'e.g., Shamitha',
              prefixIcon: const Icon(Icons.person_outline_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _roleController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Who you are / your role',
              hintText: 'e.g., a second-year B.Sc. IT student',
              prefixIcon: const Icon(Icons.badge_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _strengthController,
            onChanged: (_) => setState(() {}),
            maxLines: 2,
            decoration: InputDecoration(
              labelText: 'What you focus on or do well',
              hintText: 'e.g., building clean Flutter apps that solve daily problems',
              prefixIcon: const Icon(Icons.star_outline_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _goalController,
            onChanged: (_) => setState(() {}),
            maxLines: 2,
            decoration: InputDecoration(
              labelText: 'Your goal or next step',
              hintText: 'e.g., grow my skills in a junior mobile developer internship',
              prefixIcon: const Icon(Icons.flag_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            elevation: 0,
            color: colorScheme.primaryContainer.withValues(alpha: 0.45),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        hasCustomText
                            ? 'Live Preview'
                            : 'Sample Preview (${_selectedTopic.title})',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.primary,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: _copyIntro,
                        tooltip: 'Copy introduction',
                        icon: const Icon(Icons.copy_rounded, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _generatedIntro,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const SpeechTimerCard(),
          const SizedBox(height: 16),
          Text(
            'How confident do you feel?',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          ConfidenceRating(
            rating: _confidence,
            onChanged: (value) => setState(() => _confidence = value),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _saveRecord,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: const Icon(Icons.bookmark_add_outlined),
            label: const Text('Save to My Progress Log'),
          ),
        ],
      ),
    );
  }
}
