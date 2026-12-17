import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/exam_type.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class QuizSetupTabScreen extends StatelessWidget {
  const QuizSetupTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final poolCount = appState.poolWords.length;
    final exam = appState.currentExam;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Akıllı Sınav Merkezi',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              '${exam.shortName} formatında anlam, eş anlam ve cümle tamamlama (cloze) soruları çöz.',
              style: const TextStyle(fontSize: 14, color: AppColors.textSecondaryLight),
            ),
            const SizedBox(height: 24),
            _QuizModeTile(
              title: '${exam.shortName} Karma Deneme Quizi',
              subtitle:
                  'En çok çıkan kelimelerden 8 soruluk karışık test. Yanlışlar otomatik Hata Havuzuna eklenir.',
              icon: Icons.bolt_rounded,
              color: AppColors.primary,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const QuizScreen(poolOnly: false),
                ),
              ),
            ),
            const SizedBox(height: 14),
            _QuizModeTile(
              title: 'Unutulanlar Havuzu Quizi ($poolCount kelime)',
              subtitle:
                  'Sürekli yanlış yaptığın kelimeleri tekrar sorar. Üst üste 3 kez doğru bildiğin kelime havuzdan mezun olur!',
              icon: Icons.layers_rounded,
              color: AppColors.danger,
              onTap: poolCount == 0
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Hata havuzun şu an boş! Önce normal quiz çözebilirsin.',
                          ),
                        ),
                      );
                    }
                  : () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const QuizScreen(poolOnly: true),
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizModeTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuizModeTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 16),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion {
  final WordItem word;
  final String prompt;
  final String badge;
  final List<String> options;
  final String correctAnswer;
  final String explanation;

  const _QuizQuestion({
    required this.word,
    required this.prompt,
    required this.badge,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

class QuizScreen extends StatefulWidget {
  final bool poolOnly;
  const QuizScreen({super.key, required this.poolOnly});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<_QuizQuestion> _questions;
  int _currentIndex = 0;
  String? _selectedOption;
  bool _answered = false;
  int _correctCount = 0;
  final List<WordItem> _missedWords = [];

  @override
  void initState() {
    super.initState();
    _buildQuestions();
  }

  void _buildQuestions() {
    final appState = context.read<AppState>();
    final rng = Random();
    final source = widget.poolOnly
        ? List<WordItem>.from(appState.poolWords)
        : List<WordItem>.from(appState.examWords);
    source.shuffle(rng);

    final selected = source.take(8).toList();
    final allWords = appState.allWords;

    _questions = selected.asMap().entries.map((entry) {
      final idx = entry.key;
      final w = entry.value;
      final mode = idx % 3;

      if (mode == 1 && w.synonyms.isNotEmpty) {
        // Synonym Question
        final correct = w.synonyms.first;
        final distractors = allWords
            .where((o) => o.id != w.id && o.synonyms.isNotEmpty)
            .map((o) => o.synonyms.first)
            .toSet()
            .take(3)
            .toList();
        final opts = [correct, ...distractors]..shuffle(rng);
        return _QuizQuestion(
          word: w,
          badge: 'EŞ ANLAM SORUSU',
          prompt: '"${w.word}" kelimesine anlamca en yakın ifade hangisidir?',
          options: opts,
          correctAnswer: correct,
          explanation:
              '${w.word} (${w.turkishMeaning}) ≈ $correct. Zıt anlamlısı: ${w.antonyms.isNotEmpty ? w.antonyms.first : "-"}.',
        );
      } else if (mode == 2 && w.examples.isNotEmpty) {
        // Cloze Sentence Question
        final correct = w.word;
        final distractors = allWords
            .where((o) => o.id != w.id)
            .map((o) => o.word)
            .toList()
          ..shuffle(rng);
        final opts = [correct, ...distractors.take(3)]..shuffle(rng);
        return _QuizQuestion(
          word: w,
          badge: 'CLOZE CÜMLE TAMAMLAMA',
          prompt: w.examples.first.clozeSentence,
          options: opts,
          correctAnswer: correct,
          explanation:
              'Doğru kelime: ${w.word} (${w.turkishMeaning}).\nÇeviri: ${w.examples.first.turkish}',
        );
      } else {
        // EN -> TR Meaning Question
        final correct = w.turkishMeaning;
        final distractors = allWords
            .where((o) => o.id != w.id)
            .map((o) => o.turkishMeaning)
            .toList()
          ..shuffle(rng);
        final opts = [correct, ...distractors.take(3)]..shuffle(rng);
        return _QuizQuestion(
          word: w,
          badge: 'ANLAM SORUSU',
          prompt: '"${w.word}" (${w.partOfSpeech.shortTag}) kelimesinin Türkçe karşılığı nedir?',
          options: opts,
          correctAnswer: correct,
          explanation: '${w.word}: ${w.turkishMeaning}. ${w.mnemonic.memoryHookTr}',
        );
      }
    }).toList();
  }

  Future<void> _selectAnswer(String option) async {
    if (_answered) return;
    final q = _questions[_currentIndex];
    final isCorrect = option == q.correctAnswer;

    setState(() {
      _selectedOption = option;
      _answered = true;
      if (isCorrect) {
        _correctCount++;
      } else {
        _missedWords.add(q.word);
      }
    });

    await context.read<AppState>().recordQuizAnswer(q.word.id, isCorrect);
  }

  void _nextQuestion() {
    setState(() {
      _currentIndex++;
      _selectedOption = null;
      _answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: Text('Quiz için yeterli kelime bulunamadı.')),
      );
    }

    if (_currentIndex >= _questions.length) {
      return _buildResultScreen();
    }

    final q = _questions[_currentIndex];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.poolOnly
              ? 'Hata Havuzu Quizi'
              : 'Sınav Quizi (${_currentIndex + 1}/${_questions.length})',
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: (_currentIndex + 1) / _questions.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.cardDark : Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color:
                        isDark ? AppColors.borderDark : AppColors.borderLight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        q.badge,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      q.prompt,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              ...q.options.map((opt) {
                final isCorrect = opt == q.correctAnswer;
                final isSelected = opt == _selectedOption;
                Color? borderColor;
                Color? bgColor;

                if (_answered) {
                  if (isCorrect) {
                    borderColor = AppColors.success;
                    bgColor = AppColors.success.withValues(alpha: 0.14);
                  } else if (isSelected) {
                    borderColor = AppColors.danger;
                    bgColor = AppColors.danger.withValues(alpha: 0.14);
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _selectAnswer(opt),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: bgColor ??
                            (isDark ? AppColors.cardDark : Colors.white),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: borderColor ??
                              (isDark
                                  ? AppColors.borderDark
                                  : AppColors.borderLight),
                          width: borderColor != null ? 1.8 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              opt,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (_answered && isCorrect)
                            const Icon(Icons.check_circle_rounded,
                                color: AppColors.success)
                          else if (_answered && isSelected && !isCorrect)
                            const Icon(Icons.cancel_rounded,
                                color: AppColors.danger),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (_answered) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.info.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    q.explanation,
                    style: const TextStyle(fontSize: 13, height: 1.4),
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _nextQuestion,
                  child: Text(
                    _currentIndex + 1 == _questions.length
                        ? 'Sonucu Gör'
                        : 'Sonraki Soru',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultScreen() {
    final pct = ((_correctCount / _questions.length) * 100).round();
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Sonucu')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                pct >= 75 ? '🏆' : '💪',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 64),
              ),
              const SizedBox(height: 12),
              Text(
                '%$pct Başarı!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${_questions.length} sorudan $_correctCount doğru yaptın.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 20),
              if (_missedWords.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Kelime Havuzuna Eklenenler:',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.danger,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: _missedWords
                            .map((w) => Chip(label: Text(w.word)))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Tamamla ve Dön'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
