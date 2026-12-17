import 'exam_type.dart';

enum PartOfSpeech {
  verb,
  noun,
  adjective,
  adverb,
  phrasalVerb,
  connector,
}

extension PartOfSpeechExtension on PartOfSpeech {
  String get labelTr {
    switch (this) {
      case PartOfSpeech.verb:
        return 'Fiil (Verb)';
      case PartOfSpeech.noun:
        return 'İsim (Noun)';
      case PartOfSpeech.adjective:
        return 'Sıfat (Adjective)';
      case PartOfSpeech.adverb:
        return 'Zarf (Adverb)';
      case PartOfSpeech.phrasalVerb:
        return 'Deyimsel Fiil';
      case PartOfSpeech.connector:
        return 'Bağlaç (Connector)';
    }
  }

  String get shortTag {
    switch (this) {
      case PartOfSpeech.verb:
        return 'v.';
      case PartOfSpeech.noun:
        return 'n.';
      case PartOfSpeech.adjective:
        return 'adj.';
      case PartOfSpeech.adverb:
        return 'adv.';
      case PartOfSpeech.phrasalVerb:
        return 'phr. v.';
      case PartOfSpeech.connector:
        return 'conj.';
    }
  }
}

class NearSynonym {
  final String word;
  final String turkish;
  final String nuanceNote;

  const NearSynonym({
    required this.word,
    required this.turkish,
    required this.nuanceNote,
  });
}

class PastAppearance {
  final int year;
  final ExamType exam;
  final String questionType; // e.g. 'Kelime Sorusu', 'Cloze Test', 'Paragraf'

  const PastAppearance({
    required this.year,
    required this.exam,
    required this.questionType,
  });
}

class ExampleSentence {
  final String english;
  final String turkish;
  final String clozeSentence; // sentence with '_____' instead of target word
  final String sourceTag; // e.g. '2023 YDS Benzeri', 'Akademik Bağlam'

  const ExampleSentence({
    required this.english,
    required this.turkish,
    required this.clozeSentence,
    this.sourceTag = 'Akademik Bağlam',
  });
}

class MnemonicScene {
  final List<String> storyFrames; // 3-step animated storyboard frames
  final String visualCueEmoji;
  final String chantRhythmLine; // rhythmic rap/song line to memorize
  final String memoryHookTr;

  const MnemonicScene({
    required this.storyFrames,
    required this.visualCueEmoji,
    required this.chantRhythmLine,
    required this.memoryHookTr,
  });
}

class WordItem {
  final String id;
  final String word;
  final String phonetic;
  final PartOfSpeech partOfSpeech;
  final String turkishMeaning;
  final String englishDefinition;
  final List<String> synonyms;
  final List<String> antonyms;
  final List<NearSynonym> nearSynonyms;
  final List<ExamType> examTags;
  final int frequencyScore; // 1-100
  final String difficulty; // 'B2', 'C1', 'C2'
  final List<PastAppearance> pastAppearances;
  final List<ExampleSentence> examples;
  final String rootAnalysis;
  final MnemonicScene mnemonic;

  // Live API enriched fields (populated dynamically)
  final String? apiAudioUrl;
  final List<String> apiExtraDefinitions;
  final List<String> apiExtraSynonyms;
  final bool isEnrichedFromApi;

  const WordItem({
    required this.id,
    required this.word,
    required this.phonetic,
    required this.partOfSpeech,
    required this.turkishMeaning,
    required this.englishDefinition,
    required this.synonyms,
    required this.antonyms,
    required this.nearSynonyms,
    required this.examTags,
    required this.frequencyScore,
    required this.difficulty,
    required this.pastAppearances,
    required this.examples,
    required this.rootAnalysis,
    required this.mnemonic,
    this.apiAudioUrl,
    this.apiExtraDefinitions = const [],
    this.apiExtraSynonyms = const [],
    this.isEnrichedFromApi = false,
  });

  WordItem copyWith({
    String? phonetic,
    String? apiAudioUrl,
    List<String>? apiExtraDefinitions,
    List<String>? apiExtraSynonyms,
    bool? isEnrichedFromApi,
  }) {
    return WordItem(
      id: id,
      word: word,
      phonetic: phonetic ?? this.phonetic,
      partOfSpeech: partOfSpeech,
      turkishMeaning: turkishMeaning,
      englishDefinition: englishDefinition,
      synonyms: synonyms,
      antonyms: antonyms,
      nearSynonyms: nearSynonyms,
      examTags: examTags,
      frequencyScore: frequencyScore,
      difficulty: difficulty,
      pastAppearances: pastAppearances,
      examples: examples,
      rootAnalysis: rootAnalysis,
      mnemonic: mnemonic,
      apiAudioUrl: apiAudioUrl ?? this.apiAudioUrl,
      apiExtraDefinitions: apiExtraDefinitions ?? this.apiExtraDefinitions,
      apiExtraSynonyms: apiExtraSynonyms ?? this.apiExtraSynonyms,
      isEnrichedFromApi: isEnrichedFromApi ?? this.isEnrichedFromApi,
    );
  }
}
