import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/exam_type.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class WordStudyScreen extends StatefulWidget {
  const WordStudyScreen({super.key});

  @override
  State<WordStudyScreen> createState() => _WordStudyScreenState();
}

class _WordStudyScreenState extends State<WordStudyScreen>
    with SingleTickerProviderStateMixin {
  int _index = 0;
  bool _isFlipped = false;
  PartOfSpeech? _posFilter;

  late final AnimationController _flipCtrl;

  @override
  void initState() {
    super.initState();
    _flipCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
  }

  @override
  void dispose() {
    _flipCtrl.dispose();
    super.dispose();
  }

  void _toggleFlip() {
    if (_isFlipped) {
      _flipCtrl.reverse();
    } else {
      _flipCtrl.forward();
    }
    setState(() => _isFlipped = !_isFlipped);
  }

  void _goTo(int nextIndex, int total) {
    if (total == 0) return;
    _flipCtrl.reset();
    setState(() {
      _isFlipped = false;
      _index = (nextIndex + total) % total;
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final allExamWords = appState.examWords;
    final words = _posFilter == null
        ? allExamWords
        : allExamWords.where((w) => w.partOfSpeech == _posFilter).toList();

    final safeIndex = words.isEmpty ? 0 : _index % words.length;
    final current = words.isEmpty ? null : words[safeIndex];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('${appState.currentExam.shortName} • En Çok Çıkanlar'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Part of Speech Filter Chips
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('Tümü'),
                      selected: _posFilter == null,
                      onSelected: (_) => setState(() {
                        _posFilter = null;
                        _index = 0;
                      }),
                    ),
                  ),
                  ...PartOfSpeech.values.map(
                    (pos) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(pos.labelTr.split(' ').first),
                        selected: _posFilter == pos,
                        onSelected: (_) => setState(() {
                          _posFilter = pos;
                          _index = 0;
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            if (current == null)
              const Expanded(
                child: Center(
                  child: Text('Bu kategoride kelime bulunamadı.'),
                ),
              )
            else ...[
              // Progress indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Text(
                      'Kart ${safeIndex + 1} / ${words.length}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Sınav Frekansı: %${current.frequencyScore}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // 3D Flip Card
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GestureDetector(
                    onTap: _toggleFlip,
                    child: AnimatedBuilder(
                      animation: _flipCtrl,
                      builder: (context, _) {
                        final angle = _flipCtrl.value * math.pi;
                        final showBack = angle > math.pi / 2;
                        return Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001)
                            ..rotateY(angle),
                          child: showBack
                              ? Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.identity()
                                    ..rotateY(math.pi),
                                  child: _buildBackCard(current, appState, isDark),
                                )
                              : _buildFrontCard(current, appState, isDark),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Action Buttons
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Row(
                  children: [
                    IconButton.outlined(
                      onPressed: () => _goTo(safeIndex - 1, words.length),
                      icon: const Icon(Icons.chevron_left_rounded),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          await appState.addToWrongPool(current.id);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '"${current.word}" Tekrar Havuzuna eklendi.',
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                          _goTo(safeIndex + 1, words.length);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.danger,
                          side: const BorderSide(color: AppColors.danger),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Zor / Havuza At'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          await appState.markWordLearned(current.id);
                          _goTo(safeIndex + 1, words.length);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.success,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.check_rounded),
                        label: const Text('Öğrendim'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.outlined(
                      onPressed: () => _goTo(safeIndex + 1, words.length),
                      icon: const Icon(Icons.chevron_right_rounded),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFrontCard(WordItem item, AppState appState, bool isDark) {
    final isFav =
        appState.profile?.favoriteWordIds.contains(item.id) ?? false;
    final loadingApi = appState.isApiLoading(item.id);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Chip(
                label: Text('${item.partOfSpeech.shortTag} • ${item.difficulty}'),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => appState.toggleFavorite(item.id),
                icon: Icon(
                  isFav ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: isFav ? AppColors.accent : null,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            item.mnemonic.visualCueEmoji,
            style: const TextStyle(fontSize: 44),
          ),
          const SizedBox(height: 12),
          Text(
            item.word,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.phonetic,
            style: TextStyle(
              fontSize: 16,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              FilledButton.tonalIcon(
                onPressed: () => appState.speak(item),
                icon: const Icon(Icons.volume_up_rounded),
                label: const Text('Telaffuz'),
              ),
              OutlinedButton.icon(
                onPressed: loadingApi
                    ? null
                    : () => appState.enrichWordFromApi(item),
                icon: loadingApi
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(
                        item.isEnrichedFromApi
                            ? Icons.cloud_done_rounded
                            : Icons.cloud_download_outlined,
                      ),
                label: Text(
                  item.isEnrichedFromApi ? 'API Güncel' : 'API Detay Getir',
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            'Anlamı görmek için karta dokun ↻',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primary.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackCard(WordItem item, AppState appState, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.4), width: 1.5),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  item.word,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => appState.speak(item),
                  icon: const Icon(Icons.volume_up_rounded),
                ),
              ],
            ),
            Text(
              item.turkishMeaning,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.englishDefinition,
              style: TextStyle(
                fontSize: 13,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            const Divider(height: 24),
            if (item.synonyms.isNotEmpty) ...[
              const Text(
                'Eş Anlamlılar',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: item.synonyms
                    .map((s) => Chip(
                          label: Text(s, style: const TextStyle(fontSize: 12)),
                          visualDensity: VisualDensity.compact,
                        ))
                    .toList(),
              ),
              const SizedBox(height: 12),
            ],
            if (item.antonyms.isNotEmpty) ...[
              const Text(
                'Zıt Anlamlılar',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.danger,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: item.antonyms
                    .map((a) => Chip(
                          label: Text(a, style: const TextStyle(fontSize: 12)),
                          visualDensity: VisualDensity.compact,
                        ))
                    .toList(),
              ),
              const SizedBox(height: 12),
            ],
            if (item.examples.isNotEmpty) ...[
              const Text(
                'Sınav Cümlesi',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.examples.first.english,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.examples.first.turkish,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (item.apiExtraDefinitions.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text(
                'Canlı API Ek Tanım',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.info,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '• ${item.apiExtraDefinitions.first}',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
