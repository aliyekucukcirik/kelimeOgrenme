import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/word_model.dart';
import '../../services/app_state.dart';

class MediaLearningScreen extends StatefulWidget {
  const MediaLearningScreen({super.key});

  @override
  State<MediaLearningScreen> createState() => _MediaLearningScreenState();
}

class _MediaLearningScreenState extends State<MediaLearningScreen>
    with SingleTickerProviderStateMixin {
  int _wordIndex = 0;
  int _frameIndex = 0;
  bool _isPlayingStory = true;
  bool _isPlayingBeat = false;
  Timer? _storyTimer;
  late final AnimationController _waveCtrl;

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
    _startStoryTimer();
  }

  void _startStoryTimer() {
    _storyTimer?.cancel();
    _storyTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_isPlayingStory && mounted) {
        setState(() {
          _frameIndex = (_frameIndex + 1) % 3;
        });
      }
    });
  }

  @override
  void dispose() {
    _storyTimer?.cancel();
    _waveCtrl.dispose();
    super.dispose();
  }

  void _nextWord(int total) {
    setState(() {
      _wordIndex = (_wordIndex + 1) % total;
      _frameIndex = 0;
      _isPlayingBeat = false;
    });
  }

  void _prevWord(int total) {
    setState(() {
      _wordIndex = (_wordIndex - 1 + total) % total;
      _frameIndex = 0;
      _isPlayingBeat = false;
    });
  }

  Future<void> _playRhythmicSong(AppState appState, WordItem word) async {
    setState(() => _isPlayingBeat = true);
    await appState.speakChant(word.mnemonic.chantRhythmLine);
    if (mounted) {
      Future.delayed(const Duration(seconds: 4), () {
        if (mounted) setState(() => _isPlayingBeat = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final words = appState.examWords;
    if (words.isEmpty) {
      return const Scaffold(body: Center(child: Text('Kelime bulunamadı')));
    }
    final word = words[_wordIndex % words.length];
    final frames = word.mnemonic.storyFrames;
    final currentFrame = frames[_frameIndex % frames.length];
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Animasyon & Ritmik Ses Stüdyosu'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Animated Video-Style Storyboard Stage
              Expanded(
                flex: 5,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF1E1B4B),
                        Color(0xFF4C1D95),
                        Color(0xFF9D174D),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF9D174D).withValues(alpha: 0.3),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'SAHNE ${_frameIndex + 1}/3',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () => setState(
                              () => _isPlayingStory = !_isPlayingStory,
                            ),
                            icon: Icon(
                              _isPlayingStory
                                  ? Icons.pause_circle_filled_rounded
                                  : Icons.play_circle_filled_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      TweenAnimationBuilder<double>(
                        key: ValueKey('${word.id}_$_frameIndex'),
                        tween: Tween(begin: 0.75, end: 1.0),
                        duration: const Duration(milliseconds: 450),
                        curve: Curves.elasticOut,
                        builder: (context, scale, child) => Transform.scale(
                          scale: scale,
                          child: child,
                        ),
                        child: Text(
                          word.mnemonic.visualCueEmoji,
                          style: const TextStyle(fontSize: 64),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        word.word.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: Text(
                          currentFrame,
                          key: ValueKey(currentFrame),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Story Progress Dots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          frames.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _frameIndex == i ? 28 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _frameIndex == i
                                  ? Colors.amberAccent
                                  : Colors.white.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Musical / Rhythmic Chant Player Card
              Container(
                padding: const EdgeInsets.all(18),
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
                    Row(
                      children: [
                        const Icon(
                          Icons.music_note_rounded,
                          color: Color(0xFFEC4899),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Ritmik Şarkı & Hafıza İpucu',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        const Spacer(),
                        // Animated Sound Bars
                        AnimatedBuilder(
                          animation: _waveCtrl,
                          builder: (context, _) {
                            return Row(
                              children: List.generate(4, (i) {
                                final h = _isPlayingBeat
                                    ? 8 +
                                        14 *
                                            (0.5 +
                                                0.5 *
                                                    sin(_waveCtrl.value *
                                                            pi +
                                                        i))
                                    : 6.0;
                                return Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 2),
                                  width: 4,
                                  height: h,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEC4899),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '🎵 "${word.mnemonic.chantRhythmLine}"',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        fontStyle: FontStyle.italic,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '💡 ${word.mnemonic.memoryHookTr}',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () =>
                                _playRhythmicSong(appState, word),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFEC4899),
                            ),
                            icon: const Icon(Icons.graphic_eq_rounded),
                            label: const Text('Ritmik Söyle'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton.icon(
                          onPressed: () => appState.speak(word),
                          icon: const Icon(Icons.volume_up_rounded),
                          label: const Text('Kelime'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Navigation Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _prevWord(words.length),
                    icon: const Icon(Icons.chevron_left_rounded),
                    label: const Text('Önceki'),
                  ),
                  Text(
                    '${_wordIndex + 1} / ${words.length}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _nextWord(words.length),
                    icon: const Icon(Icons.chevron_right_rounded),
                    label: const Text('Sonraki'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
