import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:introva/models/intro_topic.dart';
import 'package:introva/models/practice_record.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService extends ChangeNotifier {
  ProgressService({this.persist = true});

  final bool persist;

  static const _completedTopicsKey = 'introva_completed_topics';
  static const _completedPromptsKey = 'introva_completed_prompts';
  static const _recordsKey = 'introva_practice_records';
  static const _userNameKey = 'introva_user_name';
  static const _userRoleKey = 'introva_user_role';
  static const _themeModeKey = 'introva_theme_mode';
  static const _practiceDaysKey = 'introva_practice_days';

  final Set<String> _completedTopicIds = {};
  final Set<String> _completedPromptIds = {};
  final Set<String> _practiceDays = {};
  final List<PracticeRecord> _records = [];
  String _userName = '';
  String _userRole = '';
  ThemeMode _themeMode = ThemeMode.system;
  bool _loaded = false;

  bool get isLoaded => _loaded;
  String get userName => _userName;
  String get userRole => _userRole;
  ThemeMode get themeMode => _themeMode;
  Set<String> get completedTopicIds => Set.unmodifiable(_completedTopicIds);
  Set<String> get completedPromptIds => Set.unmodifiable(_completedPromptIds);
  List<PracticeRecord> get records => List.unmodifiable(_records);

  int get totalCompletedTopics => _completedTopicIds.length;
  int get totalCompletedPrompts => _completedPromptIds.length;
  int get totalPracticeDays => _practiceDays.length;

  static String _dayKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  void _recordPracticeDay([DateTime? date]) {
    _practiceDays.add(_dayKey(date ?? DateTime.now()));
  }

  int get currentStreak {
    if (_practiceDays.isEmpty) return 0;
    final now = DateTime.now();
    var day = DateTime(now.year, now.month, now.day);
    if (!_practiceDays.contains(_dayKey(day))) {
      day = day.subtract(const Duration(days: 1));
      if (!_practiceDays.contains(_dayKey(day))) {
        return 0;
      }
    }
    var streak = 0;
    while (_practiceDays.contains(_dayKey(day))) {
      streak++;
      day = day.subtract(const Duration(days: 1));
    }
    return streak;
  }

  int get longestStreak {
    if (_practiceDays.isEmpty) return 0;
    final dates = _practiceDays
        .map(DateTime.tryParse)
        .whereType<DateTime>()
        .map((d) => DateTime(d.year, d.month, d.day))
        .toList()
      ..sort();
    if (dates.isEmpty) return 0;

    var best = 1;
    var run = 1;
    for (var i = 1; i < dates.length; i++) {
      final diff = dates[i].difference(dates[i - 1]).inDays;
      if (diff == 1) {
        run++;
        if (run > best) best = run;
      } else if (diff > 1) {
        run = 1;
      }
    }
    return best;
  }

  double get averageConfidence {
    if (_records.isEmpty) return 0;
    final sum = _records.fold<int>(0, (acc, r) => acc + r.confidenceRating);
    return sum / _records.length;
  }

  bool isTopicCompleted(String topicId) => _completedTopicIds.contains(topicId);

  bool isPromptCompleted(String promptId) =>
      _completedPromptIds.contains(promptId);

  double getTopicProgress(IntroTopic topic) {
    if (isTopicCompleted(topic.id)) return 1.0;
    if (topic.practicePrompts.isEmpty) return 0.0;
    final done = topic.practicePrompts
        .where((p) => _completedPromptIds.contains(p.id))
        .length;
    return done / topic.practicePrompts.length;
  }

  double getOverallProgress(List<IntroTopic> topics) {
    if (topics.isEmpty) return 0.0;
    final total = topics.fold<double>(
      0.0,
      (acc, topic) => acc + getTopicProgress(topic),
    );
    return total / topics.length;
  }

  int countTotalPrompts(List<IntroTopic> topics) {
    return topics.fold<int>(0, (acc, t) => acc + t.practicePrompts.length);
  }

  Future<void> load() async {
    if (!persist) {
      _loaded = true;
      notifyListeners();
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      _completedTopicIds
        ..clear()
        ..addAll(prefs.getStringList(_completedTopicsKey) ?? const []);
      _completedPromptIds
        ..clear()
        ..addAll(prefs.getStringList(_completedPromptsKey) ?? const []);
      _practiceDays
        ..clear()
        ..addAll(prefs.getStringList(_practiceDaysKey) ?? const []);
      _userName = prefs.getString(_userNameKey) ?? '';
      _userRole = prefs.getString(_userRoleKey) ?? '';
      _themeMode = _parseThemeMode(prefs.getString(_themeModeKey));

      final rawRecords = prefs.getStringList(_recordsKey) ?? const [];
      _records.clear();
      for (final raw in rawRecords) {
        try {
          final map = jsonDecode(raw) as Map<String, dynamic>;
          _records.add(PracticeRecord.fromJson(map));
        } catch (_) {
          // Skip malformed stored entries cleanly.
        }
      }
      _records.sort((a, b) => b.completedAt.compareTo(a.completedAt));
    } catch (_) {
      // Continue cleanly in memory if preferences are unavailable.
    } finally {
      _loaded = true;
      notifyListeners();
    }
  }

  Future<void> _save() async {
    if (!persist) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
        _completedTopicsKey,
        _completedTopicIds.toList(),
      );
      await prefs.setStringList(
        _completedPromptsKey,
        _completedPromptIds.toList(),
      );
      await prefs.setStringList(
        _practiceDaysKey,
        _practiceDays.toList(),
      );
      await prefs.setStringList(
        _recordsKey,
        _records.map((r) => jsonEncode(r.toJson())).toList(),
      );
      await prefs.setString(_userNameKey, _userName);
      await prefs.setString(_userRoleKey, _userRole);
      await prefs.setString(_themeModeKey, _themeMode.name);
    } catch (_) {
      // Ignore persistence write failures gracefully.
    }
  }

  ThemeMode _parseThemeMode(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _save();
  }

  Future<void> resetProgress() async {
    _completedTopicIds.clear();
    _completedPromptIds.clear();
    _practiceDays.clear();
    _records.clear();
    notifyListeners();
    await _save();
  }

  Future<void> toggleTopicComplete(String topicId) async {
    if (_completedTopicIds.contains(topicId)) {
      _completedTopicIds.remove(topicId);
    } else {
      _completedTopicIds.add(topicId);
      _recordPracticeDay();
    }
    notifyListeners();
    await _save();
  }

  Future<void> togglePromptComplete(IntroTopic topic, String promptId) async {
    if (_completedPromptIds.contains(promptId)) {
      _completedPromptIds.remove(promptId);
    } else {
      _completedPromptIds.add(promptId);
      _recordPracticeDay();
      final allDone = topic.practicePrompts
          .every((p) => _completedPromptIds.contains(p.id));
      if (allDone) {
        _completedTopicIds.add(topic.id);
      }
    }
    notifyListeners();
    await _save();
  }

  Future<void> addRecord(PracticeRecord record) async {
    _records.insert(0, record);
    _recordPracticeDay(record.completedAt);
    notifyListeners();
    await _save();
  }

  Future<void> deleteRecord(String recordId) async {
    _records.removeWhere((r) => r.id == recordId);
    notifyListeners();
    await _save();
  }

  Future<void> toggleFavoriteRecord(String recordId) async {
    final index = _records.indexWhere((r) => r.id == recordId);
    if (index == -1) return;
    final current = _records[index];
    _records[index] = current.copyWith(isFavorite: !current.isFavorite);
    notifyListeners();
    await _save();
  }

  Future<void> updateRecord({
    required String recordId,
    required String draftText,
    required int confidenceRating,
  }) async {
    final index = _records.indexWhere((r) => r.id == recordId);
    if (index == -1) return;
    _records[index] = _records[index].copyWith(
      draftText: draftText.trim(),
      confidenceRating: confidenceRating.clamp(1, 5),
    );
    notifyListeners();
    await _save();
  }

  Future<void> updateProfile({
    required String name,
    required String role,
  }) async {
    _userName = name.trim();
    _userRole = role.trim();
    notifyListeners();
    await _save();
  }
}
