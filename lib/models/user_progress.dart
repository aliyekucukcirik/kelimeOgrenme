import 'dart:convert';
import 'exam_type.dart';

class PoolWordEntry {
  final String wordId;
  final int mistakeCount;
  final int consecutiveCorrect; // graduates from pool at 3
  final DateTime lastMistakeAt;

  const PoolWordEntry({
    required this.wordId,
    required this.mistakeCount,
    required this.consecutiveCorrect,
    required this.lastMistakeAt,
  });

  PoolWordEntry copyWith({
    int? mistakeCount,
    int? consecutiveCorrect,
    DateTime? lastMistakeAt,
  }) {
    return PoolWordEntry(
      wordId: wordId,
      mistakeCount: mistakeCount ?? this.mistakeCount,
      consecutiveCorrect: consecutiveCorrect ?? this.consecutiveCorrect,
      lastMistakeAt: lastMistakeAt ?? this.lastMistakeAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'wordId': wordId,
        'mistakeCount': mistakeCount,
        'consecutiveCorrect': consecutiveCorrect,
        'lastMistakeAt': lastMistakeAt.toIso8601String(),
      };

  factory PoolWordEntry.fromJson(Map<String, dynamic> json) => PoolWordEntry(
        wordId: json['wordId'] as String,
        mistakeCount: json['mistakeCount'] as int? ?? 1,
        consecutiveCorrect: json['consecutiveCorrect'] as int? ?? 0,
        lastMistakeAt: DateTime.tryParse(json['lastMistakeAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class UserProfile {
  final String name;
  final String email;
  final ExamType selectedExam;
  final int xp;
  final int streakDays;
  final int dailyGoalWords;
  final int todayStudiedCount;
  final List<String> learnedWordIds;
  final List<String> favoriteWordIds;
  final Map<String, PoolWordEntry> wrongWordPool;
  final bool isDarkMode;

  const UserProfile({
    required this.name,
    required this.email,
    required this.selectedExam,
    this.xp = 0,
    this.streakDays = 1,
    this.dailyGoalWords = 15,
    this.todayStudiedCount = 0,
    this.learnedWordIds = const [],
    this.favoriteWordIds = const [],
    this.wrongWordPool = const {},
    this.isDarkMode = false,
  });

  int get level => (xp ~/ 250) + 1;
  int get xpInCurrentLevel => xp % 250;
  double get dailyProgress =>
      (todayStudiedCount / dailyGoalWords).clamp(0.0, 1.0);

  UserProfile copyWith({
    String? name,
    String? email,
    ExamType? selectedExam,
    int? xp,
    int? streakDays,
    int? dailyGoalWords,
    int? todayStudiedCount,
    List<String>? learnedWordIds,
    List<String>? favoriteWordIds,
    Map<String, PoolWordEntry>? wrongWordPool,
    bool? isDarkMode,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      selectedExam: selectedExam ?? this.selectedExam,
      xp: xp ?? this.xp,
      streakDays: streakDays ?? this.streakDays,
      dailyGoalWords: dailyGoalWords ?? this.dailyGoalWords,
      todayStudiedCount: todayStudiedCount ?? this.todayStudiedCount,
      learnedWordIds: learnedWordIds ?? this.learnedWordIds,
      favoriteWordIds: favoriteWordIds ?? this.favoriteWordIds,
      wrongWordPool: wrongWordPool ?? this.wrongWordPool,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }

  String toJsonString() {
    return jsonEncode({
      'name': name,
      'email': email,
      'selectedExam': selectedExam.name,
      'xp': xp,
      'streakDays': streakDays,
      'dailyGoalWords': dailyGoalWords,
      'todayStudiedCount': todayStudiedCount,
      'learnedWordIds': learnedWordIds,
      'favoriteWordIds': favoriteWordIds,
      'wrongWordPool': wrongWordPool.map((k, v) => MapEntry(k, v.toJson())),
      'isDarkMode': isDarkMode,
    });
  }

  factory UserProfile.fromJsonString(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final examName = map['selectedExam'] as String? ?? 'yds';
    final exam = ExamType.values.firstWhere(
      (e) => e.name == examName,
      orElse: () => ExamType.yds,
    );
    final rawPool = map['wrongWordPool'] as Map<String, dynamic>? ?? {};
    final pool = rawPool.map(
      (k, v) => MapEntry(k, PoolWordEntry.fromJson(v as Map<String, dynamic>)),
    );
    return UserProfile(
      name: map['name'] as String? ?? 'Öğrenci',
      email: map['email'] as String? ?? '',
      selectedExam: exam,
      xp: map['xp'] as int? ?? 0,
      streakDays: map['streakDays'] as int? ?? 1,
      dailyGoalWords: map['dailyGoalWords'] as int? ?? 15,
      todayStudiedCount: map['todayStudiedCount'] as int? ?? 0,
      learnedWordIds: List<String>.from(map['learnedWordIds'] ?? []),
      favoriteWordIds: List<String>.from(map['favoriteWordIds'] ?? []),
      wrongWordPool: pool,
      isDarkMode: map['isDarkMode'] as bool? ?? false,
    );
  }
}
