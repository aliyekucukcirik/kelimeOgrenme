import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/exam_words_dataset.dart';
import '../models/exam_type.dart';
import '../models/user_progress.dart';
import '../models/word_model.dart';
import 'api_service.dart';
import 'audio_service.dart';

class AppState extends ChangeNotifier {
  static const String _profileKey = 'lexi_exam_user_profile_v1';

  final ApiService apiService = ApiService();
 late final AudioService audioService = AudioService();

  UserProfile? _profile;
  bool _isLoading = true;
  final Map<String, WordItem> _enrichedWords = {};
  final Set<String> _loadingApiWords = {};

  UserProfile? get profile => _profile;
  bool get isLoggedIn => _profile != null;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _profile?.isDarkMode ?? false;
  ExamType get currentExam => _profile?.selectedExam ?? ExamType.yds;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_profileKey);
      if (raw != null && raw.isNotEmpty) {
        _profile = UserProfile.fromJsonString(raw);
      }
    } catch (_) {
      _profile = null;
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveProfile() async {
    if (_profile == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, _profile!.toJsonString());
  }

  Future<void> login({
    required String name,
    required String email,
    required ExamType exam,
  }) async {
    _profile = UserProfile(
      name: name.trim().isEmpty ? 'Sınav Adayı' : name.trim(),
      email: email.trim(),
      selectedExam: exam,
      xp: 40,
      streakDays: 1,
    );
    await _saveProfile();
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
    _profile = null;
    notifyListeners();
  }

  Future<void> selectExam(ExamType exam) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(selectedExam: exam);
    await _saveProfile();
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(isDarkMode: !_profile!.isDarkMode);
    await _saveProfile();
    notifyListeners();
  }

  List<WordItem> get examWords {
    final base = ExamWordsDataset.forExam(currentExam);
    return base.map((w) => _enrichedWords[w.id] ?? w).toList();
  }

  List<WordItem> get allWords {
    return ExamWordsDataset.words.map((w) => _enrichedWords[w.id] ?? w).toList();
  }

  WordItem getWord(WordItem original) => _enrichedWords[original.id] ?? original;

  bool isApiLoading(String wordId) => _loadingApiWords.contains(wordId);

  Future<WordItem> enrichWordFromApi(WordItem item) async {
    if (item.isEnrichedFromApi || _loadingApiWords.contains(item.id)) {
      return _enrichedWords[item.id] ?? item;
    }
    _loadingApiWords.add(item.id);
    notifyListeners();

    final data = await apiService.fetchWordDetails(item.word);
    _loadingApiWords.remove(item.id);

    if (data != null) {
      final updated = item.copyWith(
        phonetic: (data.phonetic != null && data.phonetic!.isNotEmpty)
            ? data.phonetic
            : item.phonetic,
        apiAudioUrl: data.audioUrl,
        apiExtraDefinitions: data.definitions,
        apiExtraSynonyms: data.synonyms,
        isEnrichedFromApi: true,
      );
      _enrichedWords[item.id] = updated;
      notifyListeners();
      return updated;
    }
    notifyListeners();
    return item;
  }

  Future<void> markWordLearned(String wordId) async {
    if (_profile == null) return;
    final learned = Set<String>.from(_profile!.learnedWordIds)..add(wordId);
    _profile = _profile!.copyWith(
      learnedWordIds: learned.toList(),
      todayStudiedCount: _profile!.todayStudiedCount + 1,
      xp: _profile!.xp + 15,
    );
    await _saveProfile();
    notifyListeners();
  }

  Future<void> toggleFavorite(String wordId) async {
    if (_profile == null) return;
    final favs = Set<String>.from(_profile!.favoriteWordIds);
    if (favs.contains(wordId)) {
      favs.remove(wordId);
    } else {
      favs.add(wordId);
    }
    _profile = _profile!.copyWith(favoriteWordIds: favs.toList());
    await _saveProfile();
    notifyListeners();
  }

  Future<void> addToWrongPool(String wordId) async {
    if (_profile == null) return;
    final pool = Map<String, PoolWordEntry>.from(_profile!.wrongWordPool);
    final existing = pool[wordId];
    pool[wordId] = PoolWordEntry(
      wordId: wordId,
      mistakeCount: (existing?.mistakeCount ?? 0) + 1,
      consecutiveCorrect: 0,
      lastMistakeAt: DateTime.now(),
    );
    _profile = _profile!.copyWith(wrongWordPool: pool);
    await _saveProfile();
    notifyListeners();
  }

  Future<void> recordQuizAnswer(String wordId, bool isCorrect) async {
    if (_profile == null) return;
    final pool = Map<String, PoolWordEntry>.from(_profile!.wrongWordPool);
    var xpGain = isCorrect ? 20 : 5;
    final learned = Set<String>.from(_profile!.learnedWordIds);

    if (isCorrect) {
      learned.add(wordId);
      if (pool.containsKey(wordId)) {
        final entry = pool[wordId]!;
        final nextStreak = entry.consecutiveCorrect + 1;
        if (nextStreak >= 3) {
          pool.remove(wordId); // Graduated out of wrong-answer pool!
          xpGain += 30;
        } else {
          pool[wordId] = entry.copyWith(consecutiveCorrect: nextStreak);
        }
      }
    } else {
      final existing = pool[wordId];
      pool[wordId] = PoolWordEntry(
        wordId: wordId,
        mistakeCount: (existing?.mistakeCount ?? 0) + 1,
        consecutiveCorrect: 0,
        lastMistakeAt: DateTime.now(),
      );
    }

    _profile = _profile!.copyWith(
      wrongWordPool: pool,
      learnedWordIds: learned.toList(),
      todayStudiedCount: _profile!.todayStudiedCount + 1,
      xp: _profile!.xp + xpGain,
    );
    await _saveProfile();
    notifyListeners();
  }

  List<WordItem> get poolWords {
    if (_profile == null) return [];
    return _profile!.wrongWordPool.keys
        .map((id) => ExamWordsDataset.findById(id))
        .whereType<WordItem>()
        .map((w) => _enrichedWords[w.id] ?? w)
        .toList();
  }

  Future<void> speak(WordItem item) async {
    await audioService.speakWord(item.word, apiAudioUrl: item.apiAudioUrl);
  }

  Future<void> speakSentence(String sentence) async {
    await audioService.speakWord(sentence);
  }

  Future<void> speakChant(String chant) async {
    await audioService.speakRhythmicChant(chant);
  }
}
