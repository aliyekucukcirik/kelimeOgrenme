import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AudioService {
  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();
  bool _initialized = false;

  Future<void> _initTts() async {
    if (_initialized) return;
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.46);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);
    _initialized = true;
  }

  /// Speaks a word or sentence. Uses native API MP3 if available, otherwise TTS.
  Future<void> speakWord(String text, {String? apiAudioUrl}) async {
    try {
      if (apiAudioUrl != null && apiAudioUrl.isNotEmpty) {
        await _player.stop();
        await _player.play(UrlSource(apiAudioUrl));
        return;
      }
    } catch (_) {
      // Fallback to TTS if URL fails
    }

    await _initTts();
    await _tts.setSpeechRate(0.46);
    await _tts.setPitch(1.0);
    await _tts.speak(text);
  }

  /// Speaks a rhythmic mnemonic chant with slightly faster, upbeat cadence.
  Future<void> speakRhythmicChant(String chantLine) async {
    await _initTts();
    await _tts.setSpeechRate(0.54);
    await _tts.setPitch(1.12);
    await _tts.speak(chantLine);
  }

  Future<void> stop() async {
    await _player.stop();
    await _tts.stop();
  }

  void dispose() {
    _player.dispose();
    _tts.stop();
  }
}
