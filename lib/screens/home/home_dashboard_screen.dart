import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/exam_type.dart';
import '../../services/app_state.dart';
import '../auth/exam_selection_screen.dart';
import '../study/connectors_roots_screen.dart';
import '../study/context_learning_screen.dart';
import '../study/media_learning_screen.dart';
import '../study/past_exam_words_screen.dart';
import '../study/syn_ant_screen.dart';
import '../study/word_study_screen.dart';
import '../quiz/quiz_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openLiveApiSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    final appState = context.read<AppState>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return FutureBuilder(
          future: appState.apiService.fetchWordDetails(trimmed),
          builder: (context, snapshot) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Icon(Icons.cloud_done_rounded,
                          color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Canlı Sözlük API: "$trimmed"',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (snapshot.data == null)
                    const Text(
                      'Bu kelime için canlı API verisi bulunamadı veya internet bağlantısı yok.',
                      style: TextStyle(fontSize: 14),
                    )
                  else ...[
                    Row(
                      children: [
                        if (snapshot.data!.phonetic != null)
                          Chip(
                            label: Text(snapshot.data!.phonetic!),
                            avatar: const Icon(Icons.record_voice_over, size: 16),
                          ),
                        const Spacer(),
                        ElevatedButton.icon(
                          onPressed: () {
                            appState.audioService.speakWord(
                              trimmed,
                              apiAudioUrl: snapshot.data!.audioUrl,
                            );
                          },
                          icon: const Icon(Icons.volume_up_rounded, size: 18),
                          label: const Text('Dinle'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (snapshot.data!.definitions.isNotEmpty) ...[
                      const Text(
                        'İngilizce Tanımlar',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      ...snapshot.data!.definitions.take(2).map(
                            (d) => Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text('• $d',
                                  style: const TextStyle(fontSize: 14)),
                            ),
                          ),
                    ],
                    if (snapshot.data!.synonyms.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      const Text(
                        'Eş Anlamlılar (Datamuse & Dictionary API)',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: snapshot.data!.synonyms
                            .map((s) => Chip(label: Text(s)))
                            .toList(),
                      ),
                    ],
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final profile = appState.profile;
    final exam = appState.currentExam;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final examWords = appState.examWords;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Top Header Bar
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Merhaba, ${profile?.name ?? "Aday"} 👋',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${exam.fullName} hazırlığı aktif',
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ExamSelectionScreen(
                              userName: profile?.name ?? 'Aday',
                              userEmail: profile?.email ?? '',
                              isInitialOnboarding: false,
                            ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: exam.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: exam.color.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(exam.icon, size: 16, color: exam.color),
                            const SizedBox(width: 6),
                            Text(
                              exam.shortName,
                              style: TextStyle(
                                color: exam.color,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(Icons.swap_horiz_rounded,
                                size: 15, color: exam.color),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => appState.toggleDarkMode(),
                      icon: Icon(
                        isDark
                            ? Icons.light_mode_rounded
                            : Icons.dark_mode_rounded,
                      ),
                      tooltip: 'Tema Değiştir',
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Live Dictionary API Search Bar
                TextField(
                  controller: _searchCtrl,
                  textInputAction: TextInputAction.search,
                  onSubmitted: _openLiveApiSearch,
                  decoration: InputDecoration(
                    hintText: 'Herhangi bir kelimeyi API ile ara (örn. resilient)',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.arrow_circle_right_rounded,
                          color: AppColors.primary),
                      onPressed: () => _openLiveApiSearch(_searchCtrl.text),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Hero Progress Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 78,
                        height: 78,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: profile?.dailyProgress ?? 0,
                              strokeWidth: 8,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.2),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.accent,
                              ),
                              strokeCap: StrokeCap.round,
                            ),
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${profile?.todayStudiedCount ?? 0}/${profile?.dailyGoalWords ?? 15}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Text(
                                    'Hedef',
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.8),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _MiniStatPill(
                                  icon: Icons.local_fire_department_rounded,
                                  label: '${profile?.streakDays ?? 1} Gün',
                                  color: Colors.orangeAccent,
                                ),
                                const SizedBox(width: 8),
                                _MiniStatPill(
                                  icon: Icons.bolt_rounded,
                                  label: 'Lv.${profile?.level ?? 1} • ${profile?.xp ?? 0} XP',
                                  color: Colors.amberAccent,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${examWords.length} ${exam.shortName} Yüksek Frekanslı Kelime Hazır',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Hata Havuzunda ${profile?.wrongWordPool.length ?? 0} kelime tekrar bekliyor.',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.84),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                const Text(
                  'Öğrenme Sistemleri',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),

                // 2-Column Interactive Modules Grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.06,
                  children: [
                    _ModuleCard(
                      title: 'En Çok Çıkanlar',
                      subtitle: '3D Kartlar + Canlı API Telaffuz',
                      icon: Icons.style_rounded,
                      color: AppColors.primary,
                      badge: 'Frekans Sıralı',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const WordStudyScreen(),
                        ),
                      ),
                    ),
                    _ModuleCard(
                      title: 'Eş · Zıt · Yakın',
                      subtitle: 'Nüans farkları & Eşleştirme',
                      icon: Icons.compare_arrows_rounded,
                      color: AppColors.secondary,
                      badge: 'Matris + Oyun',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const SynAntScreen(),
                        ),
                      ),
                    ),
                    _ModuleCard(
                      title: 'Çıkmış Sorular',
                      subtitle: 'Tarihsel (2018-25) & Karmaşık Mod',
                      icon: Icons.history_edu_rounded,
                      color: AppColors.warning,
                      badge: 'Yıl & Zorluk',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PastExamWordsScreen(),
                        ),
                      ),
                    ),
                    _ModuleCard(
                      title: 'Cümle İçi Bağlam',
                      subtitle: 'Cloze boşluk doldurma & çeviri',
                      icon: Icons.article_rounded,
                      color: AppColors.success,
                      badge: 'Sınav Formatı',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ContextLearningScreen(),
                        ),
                      ),
                    ),
                    _ModuleCard(
                      title: 'Animasyon & Şarkı',
                      subtitle: 'Görsel sahne + ritmik ses tekrarı',
                      icon: Icons.music_video_rounded,
                      color: const Color(0xFFEC4899),
                      badge: 'Hafıza Stüdyo',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const MediaLearningScreen(),
                        ),
                      ),
                    ),
                    _ModuleCard(
                      title: 'Akıllı Sınav Quizi',
                      subtitle: 'Yanlışlar otomatik havuza eklenir',
                      icon: Icons.psychology_rounded,
                      color: AppColors.info,
                      badge: 'Adaptif Test',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const QuizScreen(poolOnly: false),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Extra Value-Add Banner: Connectors, Phrasal Verbs & Root Decoder
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ConnectorsRootsScreen(),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.cardDark : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isDark
                            ? AppColors.borderDark
                            : AppColors.borderLight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.account_tree_rounded,
                            color: AppColors.accent,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Bağlaçlar, Phrasal Verbs & Kök Analizi',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Sınavda bilmediğin kelimeleri ön ek/kök ile tahmin etme rehberi',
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
                        const Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MiniStatPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String badge;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badge,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 15,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                height: 1.3,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
