class StructureStep {
  const StructureStep({
    required this.label,
    required this.prompt,
    required this.example,
  });

  final String label;
  final String prompt;
  final String example;
}

class PracticePrompt {
  const PracticePrompt({
    required this.id,
    required this.question,
    required this.hint,
    required this.checklist,
  });

  final String id;
  final String question;
  final String hint;
  final List<String> checklist;
}

class IntroTopic {
  const IntroTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.iconKey,
    required this.colorValue,
    required this.durationMinutes,
    required this.difficulty,
    required this.whyItMatters,
    required this.keyTips,
    required this.structureSteps,
    required this.exampleIntro,
    required this.practicePrompts,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String iconKey;
  final int colorValue;
  final int durationMinutes;
  final String difficulty;
  final String whyItMatters;
  final List<String> keyTips;
  final List<StructureStep> structureSteps;
  final String exampleIntro;
  final List<PracticePrompt> practicePrompts;
}
