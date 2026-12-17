import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class ConnectorsRootsScreen extends StatelessWidget {
  const ConnectorsRootsScreen({super.key});

  static const List<Map<String, String>> _rootCards = [
    {
      'affix': 'ex- / e-',
      'meaning': 'dışarı, tamamen',
      'example': 'exacerbate (şiddetlendirmek), eradicate (kökünü kazımak)',
    },
    {
      'affix': 'in- / im- / un-',
      'meaning': 'olumsuzluk veya içine',
      'example': 'impede (engellemek), unprecedented (eşi görülmemiş)',
    },
    {
      'affix': 'pre-',
      'meaning': 'önce, önde',
      'example': 'prevalence (yaygınlık), precaution (önlem)',
    },
    {
      'affix': 're-',
      'meaning': 'tekrar, geri',
      'example': 'resilient (geri sıçrayan / dayanıklı), refute (çürütmek)',
    },
    {
      'affix': 'ambi- / amphi-',
      'meaning': 'her iki, çift',
      'example': 'ambiguous (iki anlamlı / muğlak)',
    },
    {
      'affix': 'sub-',
      'meaning': 'altında, temel',
      'example': 'substantially (önemli ölçüde), subsequent (sonraki)',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final allWords = context.watch<AppState>().allWords;
    final connectorsAndPhrasals = allWords
        .where((w) =>
            w.partOfSpeech == PartOfSpeech.connector ||
            w.partOfSpeech == PartOfSpeech.phrasalVerb)
        .toList();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Bağlaçlar & Kök Analizi'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Bağlaç & Phrasal Verbs'),
              Tab(text: 'Kök & Ek Rehberi'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: connectorsAndPhrasals.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final w = connectorsAndPhrasals[index];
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
                              color: AppColors.primary,
                            ),
                          ),
                          const Spacer(),
                          Chip(
                            label: Text(
                              w.partOfSpeech.labelTr,
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        w.turkishMeaning,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      if (w.examples.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          w.examples.first.english,
                          style: const TextStyle(
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
            ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _rootCards.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = _rootCards[index];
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
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              item['affix']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['meaning']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Örnekler: ${item['example']!}',
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
