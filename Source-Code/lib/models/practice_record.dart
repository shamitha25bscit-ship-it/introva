class PracticeRecord {
  const PracticeRecord({
    required this.id,
    required this.topicId,
    required this.topicTitle,
    required this.situation,
    required this.draftText,
    required this.completedAt,
    required this.confidenceRating,
  });

  final String id;
  final String topicId;
  final String topicTitle;
  final String situation;
  final String draftText;
  final DateTime completedAt;
  final int confidenceRating;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'topicId': topicId,
      'topicTitle': topicTitle,
      'situation': situation,
      'draftText': draftText,
      'completedAt': completedAt.toIso8601String(),
      'confidenceRating': confidenceRating,
    };
  }

  factory PracticeRecord.fromJson(Map<String, dynamic> json) {
    return PracticeRecord(
      id: json['id'] as String? ?? '',
      topicId: json['topicId'] as String? ?? '',
      topicTitle: json['topicTitle'] as String? ?? '',
      situation: json['situation'] as String? ?? '',
      draftText: json['draftText'] as String? ?? '',
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
      confidenceRating: (json['confidenceRating'] as num?)?.toInt() ?? 3,
    );
  }
}
