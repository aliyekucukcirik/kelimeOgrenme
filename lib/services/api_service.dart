import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiWordEnrichment {
  final String word;
  final String? phonetic;
  final String? audioUrl;
  final List<String> definitions;
  final List<String> synonyms;
  final List<String> antonyms;
  final String? example;

  const ApiWordEnrichment({
    required this.word,
    this.phonetic,
    this.audioUrl,
    this.definitions = const [],
    this.synonyms = const [],
    this.antonyms = const [],
    this.example,
  });
}

class ApiService {
  static const String _dictionaryBase =
      'https://api.dictionaryapi.dev/api/v2/entries/en';
  static const String _datamuseBase = 'https://api.datamuse.com/words';

  final http.Client _client;
  final Map<String, ApiWordEnrichment> _cache = {};

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Fetches live phonetic, audio pronunciation URL, definitions, and synonyms
  /// from Free Dictionary API + Datamuse API.
  Future<ApiWordEnrichment?> fetchWordDetails(String word) async {
    final cleanWord = word.trim().toLowerCase().split(' ').first;
    if (cleanWord.isEmpty) return null;

    if (_cache.containsKey(cleanWord)) {
      return _cache[cleanWord];
    }

    String? phonetic;
    String? audioUrl;
    String? example;
    final List<String> definitions = [];
    final Set<String> synonyms = {};
    final Set<String> antonyms = {};

    try {
      final dictUri = Uri.parse('$_dictionaryBase/$cleanWord');
      final response =
          await _client.get(dictUri).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as List<dynamic>;
        if (decoded.isNotEmpty) {
          final entry = decoded.first as Map<String, dynamic>;
          phonetic = entry['phonetic'] as String?;

          final phonetics = entry['phonetics'] as List<dynamic>? ?? [];
          for (final p in phonetics) {
            final pMap = p as Map<String, dynamic>;
            final audio = pMap['audio'] as String? ?? '';
            if (audio.isNotEmpty && audioUrl == null) {
              audioUrl = audio.startsWith('//') ? 'https:$audio' : audio;
            }
            if ((phonetic == null || phonetic.isEmpty) &&
                (pMap['text'] as String? ?? '').isNotEmpty) {
              phonetic = pMap['text'] as String;
            }
          }

          final meanings = entry['meanings'] as List<dynamic>? ?? [];
          for (final m in meanings) {
            final mMap = m as Map<String, dynamic>;
            for (final s in (mMap['synonyms'] as List<dynamic>? ?? [])) {
              synonyms.add(s.toString());
            }
            for (final a in (mMap['antonyms'] as List<dynamic>? ?? [])) {
              antonyms.add(a.toString());
            }
            final defs = mMap['definitions'] as List<dynamic>? ?? [];
            for (final d in defs.take(3)) {
              final dMap = d as Map<String, dynamic>;
              final defText = dMap['definition'] as String? ?? '';
              if (defText.isNotEmpty) definitions.add(defText);
              example ??= dMap['example'] as String?;
            }
          }
        }
      }
    } catch (_) {
      // Gracefully continue to Datamuse or cached fallback
    }

    // Also query Datamuse for extra synonyms if needed
    try {
      final synUri = Uri.parse('$_datamuseBase?rel_syn=$cleanWord&max=6');
      final synRes =
          await _client.get(synUri).timeout(const Duration(seconds: 5));
      if (synRes.statusCode == 200) {
        final list = jsonDecode(synRes.body) as List<dynamic>;
        for (final item in list) {
          final w = (item as Map<String, dynamic>)['word'] as String?;
          if (w != null && w.isNotEmpty) synonyms.add(w);
        }
      }
    } catch (_) {}

    if (definitions.isEmpty && synonyms.isEmpty && audioUrl == null) {
      return null;
    }

    final result = ApiWordEnrichment(
      word: cleanWord,
      phonetic: phonetic,
      audioUrl: audioUrl,
      definitions: definitions,
      synonyms: synonyms.take(8).toList(),
      antonyms: antonyms.take(6).toList(),
      example: example,
    );
    _cache[cleanWord] = result;
    return result;
  }
}
