import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/exam_type.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class PastExamWordsScreen extends StatefulWidget {
  const PastExamWordsScreen({super.key});

  @override
  State<PastExamWordsScreen> createState() => _PastExamWordsScreenState();
}

class _PastExamWordsScreenState extends State<PastExamWordsScreen> {
  bool _isComplexMode = false; // false = Tarihsel, true = Karmaşık
  int? _selectedYear;
  String _difficultyFilter = 'Tümü';
  int _shuffleSeed = 0;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final allWords = appState.allWords;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final years = allWords
        .expand((w) => w.pastAppearances.map((p) => p.year))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    List<WordItem> filtered = List.from(allWords);

    if (!_isComplexMode) {
      // Tarihsel Mod: sort chronologically by latest past appearance
      if (_selectedYear != null) {
        filtered = filtered
            .where((w) =>
                w.pastAppearances.any((p) => p.year == _selectedYear))
            .toList();
      }
      filtered.sort((a, b) {
        final aMax = a.pastAppearances.isEmpty
            ? 0
            : a.pastAppearances.map((p) => p.year).reduce(max);
        final bMax = b.pastAppearances.isEmpty
            ? 0
            : b.pastAppearances.map((p) => p.year).reduce(max);
        return bMax.compareTo(aMax);
      });
    } else {
      // Karmaşık Mod: filter by difficulty and shuffle
      if (_difficultyFilter != 'Tümü') {
        filtered = filtered
            .where((w) => w.difficulty == _difficultyFilter)
            .toList();
      }
      filtered.shuffle(Random(_shuffleSeed));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Çıkmış Sınav Kelimeleri'),
        actions: [
          if (_isComplexMode)
            IconButton(
              onPressed: () => setState(() => _shuffleSeed++),
              icon: const Icon(Icons.shuffle_rounded),
              tooltip: 'Yeniden Karıştır',
            ),
        ],
      ),
      body: Column(
        children: [
          // Mode Segmented Switch: Tarihsel vs Karmaşık
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: false,
                  icon: Icon(Icons.timeline_rounded),
                  label: Text('Tarihsel Mod'),
                ),
                ButtonSegment(
                  value: true,
                  icon: Icon(Icons.shuffle_on_rounded),
                  label: Text('Karmaşık Mod'),
                ),
              ],
              selected: {_isComplexMode},
              onSelectionChanged: (set) {
                setState(() => _isComplexMode = set.first);
              },
            ),
          ),

          // Sub-filters
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: !_isComplexMode
                  ? [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: const Text('Tüm Yıllar'),
                          selected: _selectedYear == null,
                          onSelected: (_) =>
                              setState(() => _selectedYear = null),
                        ),
                      ),
                      ...years.map(
                        (y) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text('$y'),
                            selected: _selectedYear == y,
                            onSelected: (_) =>
                                setState(() => _selectedYear = y),
                          ),
                        ),
                      ),
                    ]
                  : ['Tümü', 'B2', 'C1', 'C2']
                      .map(
                        (lvl) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(lvl == 'Tümü' ? 'Tüm Seviyeler' : lvl),
                            selected: _difficultyFilter == lvl,
                            onSelected: (_) =>
                                setState(() => _difficultyFilter = lvl),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final w = filtered[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.cardDark : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDark
                          ? AppColors.borderDark
                          : AppColors.borderLight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            w.word,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              w.difficulty,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () => appState.speak(w),
                            icon: const Icon(Icons.volume_up_rounded, size: 20),
                          ),
                        ],
                      ),
                      Text(
                        w.turkishMeaning,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: w.pastAppearances.map((p) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: p.exam.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${p.year} ${p.exam.shortName} • ${p.questionType}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: p.exam.color,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
