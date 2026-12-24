class PracticeRecord {
  const PracticeRecord({
    required this.id,
    required this.topicId,
    required this.topicTitle,
    required this.situation,
    required this.draftText,
    required this.completedAt,
    required this.confidenceRating,
    this.isFavorite = false,
  });

  final String id;
  final String topicId;
  final String topicTitle;
  final String situation;
  final String draftText;
  final DateTime completedAt;
  final int confidenceRating;
  final bool isFavorite;

  PracticeRecord copyWith({
    String? id,
    String? topicId,
    String? topicTitle,
    String? situation,
    String? draftText,
    DateTime? completedAt,
    int? confidenceRating,
    bool? isFavorite,
  }) {
    return PracticeRecord(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      topicTitle: topicTitle ?? this.topicTitle,
      situation: situation ?? this.situation,
      draftText: draftText ?? this.draftText,
      completedAt: completedAt ?? this.completedAt,
      confidenceRating: confidenceRating ?? this.confidenceRating,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'topicId': topicId,
      'topicTitle': topicTitle,
      'situation': situation,
      'draftText': draftText,
      'completedAt': completedAt.toIso8601String(),
      'confidenceRating': confidenceRating,
      'isFavorite': isFavorite,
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
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }
}
