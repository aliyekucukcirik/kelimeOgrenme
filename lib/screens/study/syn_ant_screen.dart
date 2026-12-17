import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class SynAntScreen extends StatefulWidget {
  const SynAntScreen({super.key});

  @override
  State<SynAntScreen> createState() => _SynAntScreenState();
}

class _SynAntScreenState extends State<SynAntScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = context.watch<AppState>().examWords;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eş · Zıt · Yakın Anlam'),
        bottom: TabBar(
          controller: _tabCtrl,
          tabs: const [
            Tab(icon: Icon(Icons.hub_rounded), text: 'Anlam Matrisi'),
            Tab(icon: Icon(Icons.extension_rounded), text: 'Eşleştirme Oyunu'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _SemanticMatrixTab(words: words),
          _SynonymMatchGameTab(words: words),
        ],
      ),
    );
  }
}

class _SemanticMatrixTab extends StatelessWidget {
  final List<WordItem> words;
  const _SemanticMatrixTab({required this.words});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: words.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final w = words[index];
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? AppColors.cardDark : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.borderDark : AppColors.borderLight,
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
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '(${w.partOfSpeech.shortTag})',
                    style: TextStyle(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => context.read<AppState>().speak(w),
                    icon: const Icon(Icons.volume_up_rounded, size: 20),
                  ),
                ],
              ),
              Text(
                w.turkishMeaning,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 12),
              _TagGroup(
                label: 'EŞ ANLAM (Synonyms)',
                items: w.synonyms,
                color: AppColors.success,
              ),
              const SizedBox(height: 8),
              _TagGroup(
                label: 'ZIT ANLAM (Antonyms)',
                items: w.antonyms,
                color: AppColors.danger,
              ),
              if (w.nearSynonyms.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'YAKIN ANLAM & NÜANS FARKI',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.warning,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ...w.nearSynonyms.map(
                        (ns) => Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: RichText(
                            text: TextSpan(
                              style: DefaultTextStyle.of(context).style.copyWith(
                                    fontSize: 12.5,
                                    height: 1.35,
                                  ),
                              children: [
                                TextSpan(
                                  text: '${ns.word} (${ns.turkish}): ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(text: ns.nuanceNote),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _TagGroup extends StatelessWidget {
  final String label;
  final List<String> items;
  final Color color;

  const _TagGroup({
    required this.label,
    required this.items,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: items
              .map(
                (t) => Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    t,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _SynonymMatchGameTab extends StatefulWidget {
  final List<WordItem> words;
  const _SynonymMatchGameTab({required this.words});

  @override
  State<_SynonymMatchGameTab> createState() => _SynonymMatchGameTabState();
}

class _SynonymMatchGameTabState extends State<_SynonymMatchGameTab> {
  late List<WordItem> _roundWords;
  late List<String> _rightSynonyms;
  String? _selectedLeftId;
  final Set<String> _matchedIds = {};
  int _score = 0;

  @override
  void initState() {
    super.initState();
    _startRound();
  }

  void _startRound() {
    final pool = widget.words.where((w) => w.synonyms.isNotEmpty).toList()
      ..shuffle(Random());
    _roundWords = pool.take(5).toList();
    _rightSynonyms = _roundWords.map((w) => w.synonyms.first).toList()
      ..shuffle(Random());
    _selectedLeftId = null;
    _matchedIds.clear();
  }

  void _onTapRight(String syn) {
    if (_selectedLeftId == null) return;
    final leftWord =
        _roundWords.firstWhere((w) => w.id == _selectedLeftId);
    if (leftWord.synonyms.first == syn) {
      setState(() {
        _matchedIds.add(leftWord.id);
        _selectedLeftId = null;
        _score += 10;
      });
    } else {
      setState(() => _selectedLeftId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yanlış eşleşme! Tekrar dene.'),
          duration: Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final allDone = _matchedIds.length == _roundWords.length;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'Soldan kelimeyi seç, sağdan eş anlamlısını bul',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const Spacer(),
              Chip(
                label: Text('Puan: $_score'),
                avatar: const Icon(Icons.stars_rounded, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: allDone
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🎉', style: TextStyle(fontSize: 52)),
                        const SizedBox(height: 12),
                        const Text(
                          'Tur Tamamlandı!',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () => setState(_startRound),
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Yeni Tur Başlat'),
                        ),
                      ],
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: _roundWords.map((w) {
                            final matched = _matchedIds.contains(w.id);
                            final selected = _selectedLeftId == w.id;
                            return SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: matched
                                    ? null
                                    : () =>
                                        setState(() => _selectedLeftId = w.id),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: matched
                                      ? AppColors.success
                                      : (selected
                                          ? AppColors.primary
                                          : AppColors.primaryLight),
                                  foregroundColor:
                                      (matched || selected)
                                          ? Colors.white
                                          : AppColors.textPrimaryLight,
                                ),
                                child: Text(w.word),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: _rightSynonyms.map((syn) {
                            final owner = _roundWords
                                .firstWhere((w) => w.synonyms.first == syn);
                            final matched = _matchedIds.contains(owner.id);
                            return SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: matched ? null : () => _onTapRight(syn),
                                style: OutlinedButton.styleFrom(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(syn),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
