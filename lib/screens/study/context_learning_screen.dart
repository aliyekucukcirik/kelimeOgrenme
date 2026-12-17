import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class ContextLearningScreen extends StatefulWidget {
  const ContextLearningScreen({super.key});

  @override
  State<ContextLearningScreen> createState() => _ContextLearningScreenState();
}

class _ContextLearningScreenState extends State<ContextLearningScreen> {
  final Set<String> _revealedIds = {};
  final Map<String, bool> _checkedAnswers = {};

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final words = appState.examWords
        .where((w) => w.examples.isNotEmpty)
        .toList();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cümle İçi Bağlam (Cloze)'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: words.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final w = words[index];
          final ex = w.examples.first;
          final revealed = _revealedIds.contains(w.id);

          // Build 3 distractors from other words
          final options = <String>[w.word];
          for (final other in appState.allWords) {
            if (other.id != w.id &&
                other.partOfSpeech == w.partOfSpeech &&
                options.length < 4) {
              options.add(other.word);
            }
          }
          for (final other in appState.allWords) {
            if (!options.contains(other.word) && options.length < 4) {
              options.add(other.word);
            }
          }
          options.sort();

          final isCorrect = _checkedAnswers[w.id];

          return Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isCorrect == true
                    ? AppColors.success
                    : (isCorrect == false
                        ? AppColors.danger
                        : (isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight)),
                width: isCorrect != null ? 1.6 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.info.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        ex.sourceTag,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.info,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => appState.speakSentence(ex.english),
                      icon: const Icon(Icons.volume_up_rounded),
                      tooltip: 'Cümleyi Dinle',
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  revealed ? ex.english : ex.clozeSentence,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: options.map((opt) {
                    return ActionChip(
                      label: Text(opt),
                      backgroundColor: revealed && opt == w.word
                          ? AppColors.success.withValues(alpha: 0.2)
                          : null,
                      onPressed: () {
                        final ok = opt == w.word;
                        setState(() {
                          _revealedIds.add(w.id);
                          _checkedAnswers[w.id] = ok;
                        });
                        appState.recordQuizAnswer(w.id, ok);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          if (revealed) {
                            _revealedIds.remove(w.id);
                          } else {
                            _revealedIds.add(w.id);
                          }
                        });
                      },
                      icon: Icon(
                        revealed
                            ? Icons.visibility_off_rounded
                            : Icons.translate_rounded,
                        size: 18,
                      ),
                      label: Text(
                        revealed ? 'Çeviriyi Gizle' : 'Cevabı & Çeviriyi Gör',
                      ),
                    ),
                  ],
                ),
                if (revealed) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${w.word} = ${w.turkishMeaning}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          ex.turkish,
                          style: const TextStyle(fontSize: 13, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
