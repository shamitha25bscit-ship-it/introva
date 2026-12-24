import 'package:material_ui/material_ui.dart';

class ConfidenceRating extends StatelessWidget {
  const ConfidenceRating({
    super.key,
    required this.rating,
    required this.onChanged,
  });

  final int rating;
  final ValueChanged<int> onChanged;

  static const _labels = [
    '',
    'Just starting',
    'Getting clearer',
    'Comfortable',
    'Confident',
    'Ready to shine',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                onPressed: () => onChanged(i),
                tooltip: _labels[i],
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  i <= rating
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  color: i <= rating
                      ? const Color(0xFFF59E0B)
                      : theme.colorScheme.onSurfaceVariant,
                  size: 30,
                ),
              ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                _labels[rating.clamp(1, 5)],
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
