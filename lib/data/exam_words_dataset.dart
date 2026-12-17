import '../models/exam_type.dart';
import '../models/word_model.dart';

class ExamWordsDataset {
  static const List<WordItem> words = [
    WordItem(
      id: 'w_exacerbate',
      word: 'exacerbate',
      phonetic: '/ɪɡˈzæs.ə.beɪt/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'kötüleştirmek, şiddetlendirmek, alevlendirmek',
      englishDefinition: 'To make a problem, bad situation, or negative feeling worse.',
      synonyms: ['aggravate', 'worsen', 'intensify', 'compound'],
      antonyms: ['alleviate', 'mitigate', 'ameliorate', 'soothe'],
      nearSynonyms: [
        NearSynonym(
          word: 'aggravate',
          turkish: 'ağırlaştırmak',
          nuanceNote: 'Genelde fiziksel rahatsızlık veya durumları daha da kötüleştirmek için kullanılır.',
        ),
        NearSynonym(
          word: 'escalate',
          turkish: 'tırmandırmak',
          nuanceNote: 'Özellikle çatışma, kriz veya fiyatların aşamalı olarak artmasını vurgular.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSaglik, ExamType.yokdilSosyal, ExamType.ydt],
      frequencyScore: 98,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2023, exam: ExamType.yokdilSaglik, questionType: 'Cloze Test'),
        PastAppearance(year: 2021, exam: ExamType.ydt, questionType: 'Paragraf'),
        PastAppearance(year: 2019, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Rising global temperatures continue to exacerbate droughts in arid regions.',
          turkish: 'Artan küresel sıcaklıklar kurak bölgelerdeki kuraklıkları daha da şiddetlendirmeye devam ediyor.',
          clozeSentence: 'Rising global temperatures continue to _____ droughts in arid regions.',
          sourceTag: '2024 YDS Benzeri',
        ),
      ],
      rootAnalysis: 'ex- (dışarı/tamamen) + acerbus (acı, sert) → acıyı daha da artırmak',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Küçük bir yangın kıvılcımı görülüyor 🔥',
          'Üzerine rüzgar ve benzin eklenince alevler büyüyor 💨',
          'EXACERBATE = Var olan kötü durumu daha da alevlendirmek!',
        ],
        visualCueEmoji: '🔥',
        chantRhythmLine: 'Ex-a-cer-bate! Don’t make it worse, don’t aggravate! Mitigate, don’t exacerbate!',
        memoryHookTr: '"Egzersiz" yaparken sakatlığı zorlarsan ağrıyı EXACERBATE (kötüleştirir) edersin.',
      ),
    ),
    WordItem(
      id: 'w_mitigate',
      word: 'mitigate',
      phonetic: '/ˈmɪt.ɪ.ɡeɪt/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'hafifletmek, azaltmak, yatıştırmak',
      englishDefinition: 'To make something less harmful, unpleasant, or bad.',
      synonyms: ['alleviate', 'reduce', 'lessen', 'attenuate'],
      antonyms: ['exacerbate', 'aggravate', 'intensify'],
      nearSynonyms: [
        NearSynonym(
          word: 'alleviate',
          turkish: 'dindirmek, hafifletmek',
          nuanceNote: 'Daha çok ağrı, acı veya yoksulluk gibi insani sıkıntılar için tercih edilir.',
        ),
        NearSynonym(
          word: 'curb',
          turkish: 'dizginlemek, frenlemek',
          nuanceNote: 'Bir artışın veya olumsuz eğilimin önüne set çekmek anlamındadır.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilFen, ExamType.yokdilSaglik, ExamType.ydt],
      frequencyScore: 97,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2025, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2023, exam: ExamType.yokdilFen, questionType: 'Cümle Tamamlama'),
        PastAppearance(year: 2020, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Coastal wetlands help mitigate the destructive impact of tropical storms.',
          turkish: 'Kıyı sulak alanları tropikal fırtınaların yıkıcı etkisini hafifletmeye yardımcı olur.',
          clozeSentence: 'Coastal wetlands help _____ the destructive impact of tropical storms.',
          sourceTag: '2023 YÖKDİL Fen',
        ),
      ],
      rootAnalysis: 'mitis (yumuşak, nazik) + -igate (yapmak) → yumuşatmak, hafifletmek',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Şiddetli bir fırtına kıyıya yaklaşıyor 🌊',
          'Mangrov ormanları dalgaların gücünü kırıp yumuşatıyor 🌿',
          'MITIGATE = Zararı ve şiddeti hafifletmek!',
        ],
        visualCueEmoji: '🛡️',
        chantRhythmLine: 'Mi-ti-gate the storm, make the danger small, soften up the blow before the fall!',
        memoryHookTr: '"Miti-gate" → Mini kapı (mini gate) sel sularının şiddetini azaltır, hafifletir.',
      ),
    ),
    WordItem(
      id: 'w_ubiquitous',
      word: 'ubiquitous',
      phonetic: '/juːˈbɪk.wɪ.təs/',
      partOfSpeech: PartOfSpeech.adjective,
      turkishMeaning: 'her yerde bulunan, yaygın, her an karşılaşılan',
      englishDefinition: 'Present, appearing, or found everywhere.',
      synonyms: ['omnipresent', 'pervasive', 'universal', 'widespread'],
      antonyms: ['rare', 'scarce', 'uncommon', 'infrequent'],
      nearSynonyms: [
        NearSynonym(
          word: 'pervasive',
          turkish: 'her tarafa sinmiş, yaygın',
          nuanceNote: 'Genellikle bir etki, koku veya olumsuz bir durumun her yere yayılması için kullanılır.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen, ExamType.ydt],
      frequencyScore: 95,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yokdilSosyal, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.yds, questionType: 'Paragraf'),
        PastAppearance(year: 2018, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Smartphones have become ubiquitous in modern classrooms and workplaces.',
          turkish: 'Akıllı telefonlar modern sınıflarda ve iş yerlerinde her yerde bulunur hale geldi.',
          clozeSentence: 'Smartphones have become _____ in modern classrooms and workplaces.',
          sourceTag: '2024 YÖKDİL Sosyal',
        ),
      ],
      rootAnalysis: 'ubique (Latince: her yerde) + -ous (sıfat eki)',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Metroda, okulda, kafede herkes telefona bakıyor 📱',
          'Gözünü nereye çevirsen aynı manzara 👀',
          'UBIQUITOUS = Her yerde hazır ve nazır!',
        ],
        visualCueEmoji: '🌐',
        chantRhythmLine: 'U-bi-qui-tous, here and there, look around, it’s everywhere!',
        memoryHookTr: '"You-be-with-us" → Her yerde bizimlesin = Her yerde bulunan.',
      ),
    ),
    WordItem(
      id: 'w_unprecedented',
      word: 'unprecedented',
      phonetic: '/ʌnˈpres.ɪ.den.tɪd/',
      partOfSpeech: PartOfSpeech.adjective,
      turkishMeaning: 'benzeri görülmemiş, eşi benzeri olmayan',
      englishDefinition: 'Never done or known before.',
      synonyms: ['unparalleled', 'unmatched', 'novel', 'extraordinary'],
      antonyms: ['common', 'ordinary', 'familiar', 'conventional'],
      nearSynonyms: [
        NearSynonym(
          word: 'unparalleled',
          turkish: 'emsalsiz, kıyaslanamaz',
          nuanceNote: 'Özellikle başarı veya ölçek bakımından rakipsizliği vurgular.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilFen, ExamType.yokdilSaglik, ExamType.ydt],
      frequencyScore: 96,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yds, questionType: 'Cloze Test'),
        PastAppearance(year: 2023, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2020, exam: ExamType.yokdilSaglik, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'The vaccine was developed at an unprecedented speed thanks to global cooperation.',
          turkish: 'Aşı, küresel iş birliği sayesinde benzeri görülmemiş bir hızda geliştirildi.',
          clozeSentence: 'The vaccine was developed at an _____ speed thanks to global cooperation.',
          sourceTag: '2023 YDT Benzeri',
        ),
      ],
      rootAnalysis: 'un- (olumsuz) + pre- (önce) + cede (gitmek) → daha önce hiç gitmemiş/olmamış',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Tarih kitapları tek tek açılıyor 📜',
          'Böyle bir olayın daha önce hiç yaşanmadığı görülüyor ❗',
          'UNPRECEDENTED = Eşi benzeri görülmemiş!',
        ],
        visualCueEmoji: '🚀',
        chantRhythmLine: 'Un-pre-ce-den-ted! Never seen before, breaking every record, opening a new door!',
        memoryHookTr: 'un- (yok) + precedent (emsal) → Emsali olmayan, ilk kez görülen.',
      ),
    ),
    WordItem(
      id: 'w_corroborate',
      word: 'corroborate',
      phonetic: '/kəˈrɒb.ə.reɪt/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'doğrulamak, teyit etmek, desteklemek (kanıtla)',
      englishDefinition: 'To confirm or give support to a statement, theory, or finding.',
      synonyms: ['confirm', 'verify', 'substantiate', 'validate'],
      antonyms: ['contradict', 'refute', 'disprove', 'negate'],
      nearSynonyms: [
        NearSynonym(
          word: 'substantiate',
          turkish: 'somut kanıtla desteklemek',
          nuanceNote: 'Bir iddianın altını somut delillerle doldurmak anlamında daha güçlüdür.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen],
      frequencyScore: 91,
      difficulty: 'C2',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.yokdilSosyal, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Recent archaeological excavations corroborate the historian’s hypothesis.',
          turkish: 'Son arkeolojik kazılar tarihçinin hipotezini doğruluyor.',
          clozeSentence: 'Recent archaeological excavations _____ the historian’s hypothesis.',
          sourceTag: '2024 YDS',
        ),
      ],
      rootAnalysis: 'cor- (birlikte) + roborare (güçlendirmek, robus = güçlü) → kanıtla güçlendirmek',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Dedektif bir teori ortaya atıyor 🔍',
          'Laboratuvar raporu aynı sonucu verip teoriyi güçlendiriyor 🧪',
          'CORROBORATE = Kanıtla doğrulamak!',
        ],
        visualCueEmoji: '✅',
        chantRhythmLine: 'Cor-ro-bo-rate! Back up the claim with proof so great!',
        memoryHookTr: 'Co- (ortak) + Robot → İki robot aynı veriyi gösteriyorsa birbirini doğrular!',
      ),
    ),
    WordItem(
      id: 'w_discrepancy',
      word: 'discrepancy',
      phonetic: '/dɪˈskrep.ən.si/',
      partOfSpeech: PartOfSpeech.noun,
      turkishMeaning: 'tutarsızlık, uyuşmazlık, farklılık',
      englishDefinition: 'A lack of compatibility or similarity between two or more facts.',
      synonyms: ['inconsistency', 'divergence', 'contradiction', 'gap'],
      antonyms: ['consistency', 'agreement', 'harmony', 'correspondence'],
      nearSynonyms: [
        NearSynonym(
          word: 'disparity',
          turkish: 'eşitsizlik, uçurum',
          nuanceNote: 'Genelde gelir, hak veya imkan dağılımındaki adaletsiz farkı anlatır.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilFen, ExamType.yokdilSaglik, ExamType.ydt],
      frequencyScore: 93,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2023, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2021, exam: ExamType.yokdilFen, questionType: 'Cloze Test'),
        PastAppearance(year: 2019, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'There was a noticeable discrepancy between the official report and eyewitness accounts.',
          turkish: 'Resmi rapor ile görgü tanıklarının ifadeleri arasında belirgin bir tutarsızlık vardı.',
          clozeSentence: 'There was a noticeable _____ between the official report and eyewitness accounts.',
          sourceTag: '2023 YDS',
        ),
      ],
      rootAnalysis: 'dis- (ayrı) + crepare (çatlamak, ses çıkarmak) → uyumsuz ses çıkarmak',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Fatura 500 TL diyor, kasa 700 TL gösteriyor 🧾',
          'İki rakam birbiriyle örtüşmüyor ⚖️',
          'DISCREPANCY = Rakamlar veya ifadeler arasındaki tutarsızlık!',
        ],
        visualCueEmoji: '⚖️',
        chantRhythmLine: 'Dis-cre-pan-cy! Things don’t match, look closely and see!',
        memoryHookTr: 'Dis- (bozuk) + krep → İki krep aynı boyda değil, aralarında tutarsızlık var.',
      ),
    ),
    WordItem(
      id: 'w_nevertheless',
      word: 'nevertheless',
      phonetic: '/ˌnev.ə.ðəˈles/',
      partOfSpeech: PartOfSpeech.connector,
      turkishMeaning: 'buna rağmen, yine de, bununla birlikte',
      englishDefinition: 'In spite of that; notwithstanding; all the same.',
      synonyms: ['nonetheless', 'however', 'yet', 'still'],
      antonyms: ['therefore', 'consequently', 'accordingly'],
      nearSynonyms: [
        NearSynonym(
          word: 'notwithstanding',
          turkish: '-e karşın, buna rağmen',
          nuanceNote: 'Daha resmi ve hukuki/akademik metinlerde hem edat hem zarf olarak kullanılır.',
        ),
      ],
      examTags: [ExamType.ydt, ExamType.yokdilSosyal, ExamType.yokdilFen, ExamType.yokdilSaglik, ExamType.yds],
      frequencyScore: 99,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2025, exam: ExamType.ydt, questionType: 'Bağlaç Sorusu'),
        PastAppearance(year: 2024, exam: ExamType.yokdilSosyal, questionType: 'Cloze Test'),
        PastAppearance(year: 2022, exam: ExamType.yds, questionType: 'Cümle Tamamlama'),
      ],
      examples: [
        ExampleSentence(
          english: 'The experiment faced severe budget cuts; nevertheless, the team achieved remarkable results.',
          turkish: 'Deney ciddi bütçe kesintileriyle karşılaştı; yine de ekip kayda değer sonuçlar elde etti.',
          clozeSentence: 'The experiment faced severe budget cuts; _____, the team achieved remarkable results.',
          sourceTag: '2024 YÖKDİL',
        ),
      ],
      rootAnalysis: 'never + the + less → hiçbir şekilde daha az değil = buna rağmen',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Önünde yüksek bir engel duvarı var 🧱',
          'Engel olmasına rağmen koşucu üzerinden atlayıp devam ediyor 🏃',
          'NEVERTHELESS = Zıtlık bağlacı: Buna rağmen, yine de!',
        ],
        visualCueEmoji: '🔄',
        chantRhythmLine: 'Ne-ver-the-less, none-the-less! Even when it’s tough, we still progress!',
        memoryHookTr: 'Never-the-less: Hiç eksilmeden, yine de devam!',
      ),
    ),
    WordItem(
      id: 'w_albeit',
      word: 'albeit',
      phonetic: '/ɔːlˈbiː.ɪt/',
      partOfSpeech: PartOfSpeech.connector,
      turkishMeaning: 'her ne kadar ... olsa da, gerçi',
      englishDefinition: 'Although; even though (used before an adjective, adverb, or phrase).',
      synonyms: ['although', 'though', 'even though'],
      antonyms: ['because', 'since'],
      nearSynonyms: [
        NearSynonym(
          word: 'although',
          turkish: '-e rağmen',
          nuanceNote: 'Although tam cümle (S+V) alır; albeit ise genelde cümle olmadan sıfat/zarf/öbek alır.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen, ExamType.ydt],
      frequencyScore: 94,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yds, questionType: 'Bağlaç Sorusu'),
        PastAppearance(year: 2021, exam: ExamType.yokdilSosyal, questionType: 'Cloze Test'),
      ],
      examples: [
        ExampleSentence(
          english: 'Economic recovery has begun, albeit at a slower pace than initially projected.',
          turkish: 'Ekonomik toparlanma, başlangıçta öngörülenden daha yavaş bir hızda olsa da başladı.',
          clozeSentence: 'Economic recovery has begun, _____ at a slower pace than initially projected.',
          sourceTag: '2024 YDS',
        ),
      ],
      rootAnalysis: 'all + be + it → tamamen öyle olsa da',
      mnemonic: MnemonicScene(
        storyFrames: [
          'İyi bir haber geliyor: Toparlanma başladı 📈',
          'Küçük bir şerh düşülüyor: Biraz yavaş olsa da 🐢',
          'ALBEIT = Cümle kısaltan zarif "olsa da" bağlacı!',
        ],
        visualCueEmoji: '⚡',
        chantRhythmLine: 'Al-be-it, all be it! Shortens "although" so you can fit it!',
        memoryHookTr: 'All-be-it → "Hepsi öyle olsa da" (Although kısaltması).',
      ),
    ),
    WordItem(
      id: 'w_deteriorate',
      word: 'deteriorate',
      phonetic: '/dɪˈtɪə.ri.ə.reɪt/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'bozulmak, kötüye gitmek, aşınmak',
      englishDefinition: 'To become progressively worse.',
      synonyms: ['degrade', 'decline', 'worsen', 'degenerate'],
      antonyms: ['improve', 'ameliorate', 'recover', 'flourish'],
      nearSynonyms: [
        NearSynonym(
          word: 'erode',
          turkish: 'aşındırmak',
          nuanceNote: 'Özellikle toprak, kaya veya güvenin yavaş yavaş yıpranması için kullanılır.',
        ),
      ],
      examTags: [ExamType.yokdilSaglik, ExamType.yds, ExamType.yokdilFen, ExamType.ydt],
      frequencyScore: 94,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yokdilSaglik, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2020, exam: ExamType.yds, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'Without proper insulation, the structural integrity of the bridge will deteriorate over time.',
          turkish: 'Uygun yalıtım olmadan köprünün yapısal bütünlüğü zamanla bozulacaktır.',
          clozeSentence: 'Without proper insulation, the structural integrity of the bridge will _____ over time.',
          sourceTag: '2024 YÖKDİL Sağlık/Fen',
        ),
      ],
      rootAnalysis: 'deterior (daha kötü) + -ate (fiil eki) → daha kötü hale gelmek',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Yeni parlak bir bina görülüyor 🏛️',
          'Yıllar geçtikçe yağmur ve rüzgarla duvarlar dökülüyor 🏚️',
          'DETERIORATE = Zamanla bozulmak, kötüye gitmek!',
        ],
        visualCueEmoji: '📉',
        chantRhythmLine: 'De-te-ri-o-rate, going down, losing shape from top to ground!',
        memoryHookTr: 'De- (aşağı) + terior → Kalite aşağı iniyor, bozuluyor.',
      ),
    ),
    WordItem(
      id: 'w_bring_about',
      word: 'bring about',
      phonetic: '/brɪŋ əˈbaʊt/',
      partOfSpeech: PartOfSpeech.phrasalVerb,
      turkishMeaning: 'neden olmak, yol açmak, meydana getirmek',
      englishDefinition: 'To cause something to happen.',
      synonyms: ['cause', 'trigger', 'induce', 'generate'],
      antonyms: ['prevent', 'halt', 'inhibit'],
      nearSynonyms: [
        NearSynonym(
          word: 'give rise to',
          turkish: 'doğurmak, sebebiyet vermek',
          nuanceNote: 'Genellikle yeni bir durumun veya tartışmanın ortaya çıkmasını ifade eder.',
        ),
      ],
      examTags: [ExamType.ydt, ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen],
      frequencyScore: 97,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2025, exam: ExamType.ydt, questionType: 'Phrasal Verb'),
        PastAppearance(year: 2023, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2021, exam: ExamType.yokdilSosyal, questionType: 'Cloze Test'),
      ],
      examples: [
        ExampleSentence(
          english: 'The Industrial Revolution brought about profound changes in urban life.',
          turkish: 'Sanayi Devrimi şehir yaşamında köklü değişikliklere yol açtı.',
          clozeSentence: 'The Industrial Revolution _____ profound changes in urban life.',
          sourceTag: '2025 YDT Benzeri',
        ),
      ],
      rootAnalysis: 'bring (getirmek) + about (etrafında/ortaya) → ortaya çıkarmak, sebep olmak',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Bir domino taşına dokunuluyor 🁣',
          'Tüm taşlar sırayla devrilip büyük bir değişim başlatıyor 💥',
          'BRING ABOUT = Değişikliğe yol açmak, neden olmak!',
        ],
        visualCueEmoji: '🎯',
        chantRhythmLine: 'Bring a-bout! Make it happen, cause the change, rearrange!',
        memoryHookTr: 'Beraberinde değişim "getirmek" = yol açmak.',
      ),
    ),
    WordItem(
      id: 'w_account_for',
      word: 'account for',
      phonetic: '/əˈkaʊnt fɔːr/',
      partOfSpeech: PartOfSpeech.phrasalVerb,
      turkishMeaning: 'açıklamak; (oran/yüzde) oluşturmak, teşkil etmek',
      englishDefinition: 'To explain the reason for something, or to form a particular proportion of a whole.',
      synonyms: ['explain', 'justify', 'constitute', 'comprise'],
      antonyms: ['obscure', 'confuse'],
      nearSynonyms: [
        NearSynonym(
          word: 'make up',
          turkish: 'oluşturmak',
          nuanceNote: 'Yüzde/oran belirtirken account for ile eş anlamlıdır.',
        ),
      ],
      examTags: [ExamType.ydt, ExamType.yds, ExamType.yokdilFen, ExamType.yokdilSaglik],
      frequencyScore: 98,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.ydt, questionType: 'Phrasal Verb'),
        PastAppearance(year: 2023, exam: ExamType.yokdilFen, questionType: 'Paragraf'),
        PastAppearance(year: 2022, exam: ExamType.yds, questionType: 'Cloze Test'),
      ],
      examples: [
        ExampleSentence(
          english: 'Renewable sources now account for nearly 40% of the country’s electricity.',
          turkish: 'Yenilenebilir kaynaklar artık ülkenin elektriğinin neredeyse %40’ını oluşturuyor.',
          clozeSentence: 'Renewable sources now _____ nearly 40% of the country’s electricity.',
          sourceTag: '2024 YDT',
        ),
      ],
      rootAnalysis: 'account (hesap) + for (için) → hesabını vermek (açıklamak) veya payını oluşturmak',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Pasta grafiği %40 dilimi gösteriyor 🥧',
          'Analist bu dilimin nedenini açıklıyor 📊',
          'ACCOUNT FOR = Hem "açıklamak" hem "% oluşturmak"!',
        ],
        visualCueEmoji: '📊',
        chantRhythmLine: 'Ac-count for! Explain the why, or show the slice inside the pie!',
        memoryHookTr: 'YDS/YDT’de yüzde (%) görürsen aklına hemen ACCOUNT FOR gelsin!',
      ),
    ),
    WordItem(
      id: 'w_susceptible',
      word: 'susceptible',
      phonetic: '/səˈsep.tə.bəl/',
      partOfSpeech: PartOfSpeech.adjective,
      turkishMeaning: 'duyarlı, savunmasız, yatkın, kolay etkilenen',
      englishDefinition: 'Likely or liable to be influenced or harmed by a particular thing.',
      synonyms: ['vulnerable', 'prone', 'sensitive', 'exposed'],
      antonyms: ['immune', 'resistant', 'invulnerable'],
      nearSynonyms: [
        NearSynonym(
          word: 'prone',
          turkish: 'eğilimli, yatkın',
          nuanceNote: 'Genellikle kaza, hata veya olumsuz bir alışkanlığa yatkınlık için kullanılır.',
        ),
      ],
      examTags: [ExamType.yokdilSaglik, ExamType.yds, ExamType.yokdilFen, ExamType.ydt],
      frequencyScore: 95,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yokdilSaglik, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2019, exam: ExamType.ydt, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'Elderly patients are more susceptible to seasonal respiratory infections.',
          turkish: 'Yaşlı hastalar mevsimsel solunum yolu enfeksiyonlarına karşı daha savunmasızdır.',
          clozeSentence: 'Elderly patients are more _____ to seasonal respiratory infections.',
          sourceTag: '2024 YÖKDİL Sağlık',
        ),
      ],
      rootAnalysis: 'sus- (altından) + capere (almak) → etkiyi kolayca içine alan, açık',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Kalkanı olmayan bir asker yağmurda duruyor ☔',
          'Soğuğa ve hastalığa açık, savunmasız 🤧',
          'SUSCEPTIBLE (TO) = Duyarlı, savunmasız, yatkın!',
        ],
        visualCueEmoji: '🩹',
        chantRhythmLine: 'Sus-cep-ti-ble to! Easy to catch, open to harm, keep your immunity warm!',
        memoryHookTr: 'Sınavda genelde "susceptible TO" şeklinde "to" edatıyla çıkar!',
      ),
    ),
    WordItem(
      id: 'w_plausible',
      word: 'plausible',
      phonetic: '/ˈplɔː.zə.bəl/',
      partOfSpeech: PartOfSpeech.adjective,
      turkishMeaning: 'akla yatkın, makul, inandırıcı',
      englishDefinition: 'Seeming reasonable or probable.',
      synonyms: ['credible', 'believable', 'reasonable', 'feasible'],
      antonyms: ['implausible', 'improbable', 'absurd', 'far-fetched'],
      nearSynonyms: [
        NearSynonym(
          word: 'feasible',
          turkish: 'yapılabilir, uygulanabilir',
          nuanceNote: 'Plausible teorinin akla yatkınlığı, feasible ise planın uygulanabilirliğidir.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.ydt],
      frequencyScore: 90,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2023, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2021, exam: ExamType.yokdilSosyal, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'The researcher offered a plausible explanation for the unexpected anomaly.',
          turkish: 'Araştırmacı beklenmedik anormallik için akla yatkın bir açıklama sundu.',
          clozeSentence: 'The researcher offered a _____ explanation for the unexpected anomaly.',
          sourceTag: '2023 YDS',
        ),
      ],
      rootAnalysis: 'plaudere (alkışlamak) + -ible → alkışlanabilir, yani mantıklı/kabul edilebilir',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Jüri açıklamayı dinliyor 👩‍⚖️',
          'Herkes başını sallayıp alkışlıyor 👏',
          'PLAUSIBLE = Alkışlanacak kadar akla yatkın!',
        ],
        visualCueEmoji: '💡',
        chantRhythmLine: 'Plau-si-ble! Makes good sense, worthy of applause, no logical flaws!',
        memoryHookTr: 'Applause (alkış) kökünden gelir → alkışlanabilir, makul!',
      ),
    ),
    WordItem(
      id: 'w_substantially',
      word: 'substantially',
      phonetic: '/səbˈstæn.ʃəl.i/',
      partOfSpeech: PartOfSpeech.adverb,
      turkishMeaning: 'önemli ölçüde, büyük oranda, kayda değer biçimde',
      englishDefinition: 'To a great or significant extent.',
      synonyms: ['significantly', 'considerably', 'markedly', 'dramatically'],
      antonyms: ['slightly', 'marginally', 'negligibly'],
      nearSynonyms: [
        NearSynonym(
          word: 'drastically',
          turkish: 'sert/köklü biçimde',
          nuanceNote: 'Çok ani ve radikal değişimleri vurgulamak için tercih edilir.',
        ),
      ],
      examTags: [ExamType.ydt, ExamType.yokdilFen, ExamType.yokdilSaglik, ExamType.yds],
      frequencyScore: 96,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yokdilFen, questionType: 'Zarf Sorusu'),
        PastAppearance(year: 2023, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2020, exam: ExamType.yds, questionType: 'Cloze Test'),
      ],
      examples: [
        ExampleSentence(
          english: 'Solar panel costs have dropped substantially over the past decade.',
          turkish: 'Güneş paneli maliyetleri son on yılda önemli ölçüde düştü.',
          clozeSentence: 'Solar panel costs have dropped _____ over the past decade.',
          sourceTag: '2024 YÖKDİL Fen',
        ),
      ],
      rootAnalysis: 'sub- (alt) + stare (durmak) → sağlam temel, büyük miktar',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Grafik çubuğu %10’dan %85’e fırlıyor 📈',
          'Küçük değil, devasa bir fark var 💥',
          'SUBSTANTIALLY = Büyük oranda, önemli ölçüde!',
        ],
        visualCueEmoji: '📈',
        chantRhythmLine: 'Sub-stan-tial-ly! Not a little bit, a massive hit!',
        memoryHookTr: 'Sınavlarda increase / decrease / drop fiillerinin en sadık zarfıdır!',
      ),
    ),
    WordItem(
      id: 'w_scrutinize',
      word: 'scrutinize',
      phonetic: '/ˈskruː.tɪ.naɪz/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'titizlikle incelemek, mercek altına almak',
      englishDefinition: 'To examine or inspect closely and thoroughly.',
      synonyms: ['examine', 'inspect', 'investigate', 'analyze'],
      antonyms: ['overlook', 'neglect', 'skim', 'ignore'],
      nearSynonyms: [
        NearSynonym(
          word: 'probe',
          turkish: 'derinlemesine araştırmak',
          nuanceNote: 'Genelde gizli kalmış bir gerçeği veya suçu eşelemek anlamındadır.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen],
      frequencyScore: 89,
      difficulty: 'C2',
      pastAppearances: [
        PastAppearance(year: 2023, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2020, exam: ExamType.yokdilSosyal, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'Peer reviewers scrutinize every methodology section before publication.',
          turkish: 'Hakemler yayımlanmadan önce her yöntem bölümünü titizlikle inceler.',
          clozeSentence: 'Peer reviewers _____ every methodology section before publication.',
          sourceTag: '2023 YDS',
        ),
      ],
      rootAnalysis: 'scruta (eski eşya/parça) → en ufak parçasına kadar aramak, incelemek',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Bilim insanı büyüteci eline alıyor 🔬',
          'Her satırı tek tek mercek altına yatırıyor 🧐',
          'SCRUTINIZE = En ince detayına kadar incelemek!',
        ],
        visualCueEmoji: '🔬',
        chantRhythmLine: 'Scru-ti-nize! Check every detail with eagle eyes!',
        memoryHookTr: 'Sıkı + rutin → Sıkı bir rutinle incelemek.',
      ),
    ),
    WordItem(
      id: 'w_prevalence',
      word: 'prevalence',
      phonetic: '/ˈprev.əl.əns/',
      partOfSpeech: PartOfSpeech.noun,
      turkishMeaning: 'yaygınlık, görülme sıklığı',
      englishDefinition: 'The fact or condition of being widespread or common.',
      synonyms: ['frequency', 'widespreadness', 'commonness'],
      antonyms: ['rarity', 'scarcity', 'infrequency'],
      nearSynonyms: [
        NearSynonym(
          word: 'incidence',
          turkish: 'vaka/görülme oranı',
          nuanceNote: 'YÖKDİL Sağlık’ta incidence yeni vakaları, prevalence ise toplam yaygınlığı ifade eder.',
        ),
      ],
      examTags: [ExamType.yokdilSaglik, ExamType.yds, ExamType.yokdilSosyal],
      frequencyScore: 93,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yokdilSaglik, questionType: 'İsim Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.yds, questionType: 'Cloze Test'),
      ],
      examples: [
        ExampleSentence(
          english: 'Studies indicate an alarming rise in the prevalence of childhood obesity.',
          turkish: 'Araştırmalar çocukluk çağı obezitesinin yaygınlığında endişe verici bir artışa işaret ediyor.',
          clozeSentence: 'Studies indicate an alarming rise in the _____ of childhood obesity.',
          sourceTag: '2024 YÖKDİL Sağlık',
        ),
      ],
      rootAnalysis: 'pre- (önce/üstün) + valere (güçlü olmak) → baskın ve yaygın olmak',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Harita üzerinde kırmızı noktalar yayılıyor 🗺️',
          'Bir hastalığın veya durumun toplumdaki oranı ölçülüyor 📍',
          'PREVALENCE = Yaygınlık, görülme sıklığı!',
        ],
        visualCueEmoji: '🗺️',
        chantRhythmLine: 'Pre-va-lence! How common is it in the crowd? Count the cases out loud!',
        memoryHookTr: 'Prevail (yaygın/baskın olmak) fiilinin isim halidir.',
      ),
    ),
    WordItem(
      id: 'w_ambiguous',
      word: 'ambiguous',
      phonetic: '/æmˈbɪɡ.ju.əs/',
      partOfSpeech: PartOfSpeech.adjective,
      turkishMeaning: 'belirsiz, muğlak, iki anlamlı',
      englishDefinition: 'Open to more than one interpretation; not having one obvious meaning.',
      synonyms: ['vague', 'unclear', 'equivocal', 'obscure'],
      antonyms: ['explicit', 'clear', 'unambiguous', 'definite'],
      nearSynonyms: [
        NearSynonym(
          word: 'vague',
          turkish: 'üstü kapalı, net olmayan',
          nuanceNote: 'Vague detay eksikliğinden belirsizdir; ambiguous ise birden fazla anlama çekilebildiği için belirsizdir.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.ydt, ExamType.yokdilSosyal],
      frequencyScore: 92,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2023, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2021, exam: ExamType.yds, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'The contract contained several ambiguous clauses that led to legal disputes.',
          turkish: 'Sözleşme, hukuki anlaşmazlıklara yol açan birkaç muğlak madde içeriyordu.',
          clozeSentence: 'The contract contained several _____ clauses that led to legal disputes.',
          sourceTag: '2023 YDT',
        ),
      ],
      rootAnalysis: 'ambi- (her iki) + agere (yönlendirmek) → iki yöne de çekilebilen',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Yolda iki zıt yöne giden tabela var 🪧',
          'Hangisine gidileceği belli değil 🤔',
          'AMBIGUOUS = İki tarafa da çekilebilen, muğlak!',
        ],
        visualCueEmoji: '🌫️',
        chantRhythmLine: 'Am-bi-gu-ous! Two meanings in one, unclear till we’re done!',
        memoryHookTr: 'Ambi- (çift, bkz. amphibian) → çift anlamlı, belirsiz.',
      ),
    ),
    WordItem(
      id: 'w_foster',
      word: 'foster',
      phonetic: '/ˈfɒs.tər/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'teşvik etmek, beslemek, geliştirmek',
      englishDefinition: 'To encourage the development of something desirable.',
      synonyms: ['encourage', 'promote', 'nurture', 'cultivate'],
      antonyms: ['hinder', 'impede', 'discourage', 'suppress'],
      nearSynonyms: [
        NearSynonym(
          word: 'cultivate',
          turkish: 'yetiştirmek, geliştirmek',
          nuanceNote: 'Özellikle beceri, ilişki veya alışkanlığı sabırla besleyip büyütmek anlamındadır.',
        ),
      ],
      examTags: [ExamType.ydt, ExamType.yokdilSosyal, ExamType.yds],
      frequencyScore: 94,
      difficulty: 'B2',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.ydt, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.yokdilSosyal, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2019, exam: ExamType.yds, questionType: 'Cümle Tamamlama'),
      ],
      examples: [
        ExampleSentence(
          english: 'Interactive workshops are designed to foster creativity and teamwork among students.',
          turkish: 'Etkileşimli atölyeler öğrenciler arasında yaratıcılığı ve takım çalışmasını teşvik etmek için tasarlanmıştır.',
          clozeSentence: 'Interactive workshops are designed to _____ creativity and teamwork among students.',
          sourceTag: '2024 YDT',
        ),
      ],
      rootAnalysis: 'Eski İngilizce fostrian (beslemek, büyütmek)',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Küçük bir fidan sulanıyor 🌱',
          'Güneş ve bakım ile dev bir ağaca dönüşüyor 🌳',
          'FOSTER = Fikirleri, iş birliğini besleyip büyütmek!',
        ],
        visualCueEmoji: '🌱',
        chantRhythmLine: 'Fos-ter growth, foster care! Help good ideas bloom everywhere!',
        memoryHookTr: 'Poster asarak yeni projeyi FOSTER (teşvik) ediyoruz.',
      ),
    ),
    WordItem(
      id: 'w_impede',
      word: 'impede',
      phonetic: '/ɪmˈpiːd/',
      partOfSpeech: PartOfSpeech.verb,
      turkishMeaning: 'engellemek, sekteye uğratmak, yavaşlatmak',
      englishDefinition: 'To delay or prevent someone or something by obstructing them.',
      synonyms: ['hinder', 'obstruct', 'hamper', 'inhibit'],
      antonyms: ['facilitate', 'foster', 'expedite', 'assist'],
      nearSynonyms: [
        NearSynonym(
          word: 'hamper',
          turkish: 'köstek olmak, zorlaştırmak',
          nuanceNote: 'Bir işin akışını veya hareketini kısıtlamak anlamında çok yakındır.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilFen, ExamType.yokdilSaglik, ExamType.ydt],
      frequencyScore: 93,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yokdilFen, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2021, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Heavy snowfall can severely impede emergency rescue operations in mountain areas.',
          turkish: 'Yoğun kar yağışı dağlık bölgelerdeki acil kurtarma operasyonlarını ciddi şekilde engelleyebilir.',
          clozeSentence: 'Heavy snowfall can severely _____ emergency rescue operations in mountain areas.',
          sourceTag: '2024 YÖKDİL Fen',
        ),
      ],
      rootAnalysis: 'im- (içine) + pes/pedis (ayak) → ayağına çelme takmak, engellemek',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Koşucunun ayağına bir engel takılıyor 🚧',
          'İlerlemesi yavaşlıyor ve duruyor 🛑',
          'IMPEDE = Ayağa çelme takmak, engellemek!',
        ],
        visualCueEmoji: '🚧',
        chantRhythmLine: 'Im-pede the speed! Put a block on the track, hold the progress back!',
        memoryHookTr: 'Ped (ayak) kökünden → ayağa pranga vurmak = engellemek.',
      ),
    ),
    WordItem(
      id: 'w_resilient',
      word: 'resilient',
      phonetic: '/rɪˈzɪl.i.ənt/',
      partOfSpeech: PartOfSpeech.adjective,
      turkishMeaning: 'dayanıklı, esnek, çabuk toparlanan',
      englishDefinition: 'Able to withstand or recover quickly from difficult conditions.',
      synonyms: ['durable', 'tough', 'adaptable', 'hardy'],
      antonyms: ['fragile', 'vulnerable', 'brittle', 'weak'],
      nearSynonyms: [
        NearSynonym(
          word: 'robust',
          turkish: 'sağlam, gürbüz',
          nuanceNote: 'Robust baştan güçlü ve yıkılmaz olmayı, resilient ise darbe alsa da esneyip toparlanmayı vurgular.',
        ),
      ],
      examTags: [ExamType.yokdilSaglik, ExamType.yokdilFen, ExamType.yds, ExamType.ydt],
      frequencyScore: 92,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2025, exam: ExamType.yokdilSaglik, questionType: 'Kelime Sorusu'),
        PastAppearance(year: 2023, exam: ExamType.ydt, questionType: 'Paragraf'),
      ],
      examples: [
        ExampleSentence(
          english: 'Biodiverse ecosystems are far more resilient to sudden climate shifts.',
          turkish: 'Biyoçeşitliliğe sahip ekosistemler ani iklim değişimlerine karşı çok daha dayanıklıdır.',
          clozeSentence: 'Biodiverse ecosystems are far more _____ to sudden climate shifts.',
          sourceTag: '2025 YÖKDİL',
        ),
      ],
      rootAnalysis: 're- (geri) + salire (sıçramak) → darbe sonrası geri sıçrayan',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Bambu ağacı fırtınada yere kadar eğiliyor 🎋',
          'Fırtına geçince kırılmadan tekrar dimdik doğruluyor ✨',
          'RESILIENT = Bükülse de kırılmayan, çabuk toparlanan!',
        ],
        visualCueEmoji: '🎋',
        chantRhythmLine: 'Re-si-li-ent! Knocked down flat, bounce right back just like that!',
        memoryHookTr: 'Re- (tekrar) + silent değil, "geri sıçrama" = dayanıklılık.',
      ),
    ),
    WordItem(
      id: 'w_paradigm',
      word: 'paradigm',
      phonetic: '/ˈpær.ə.daɪm/',
      partOfSpeech: PartOfSpeech.noun,
      turkishMeaning: 'paradigma, değerler dizisi, örnek model',
      englishDefinition: 'A typical example, pattern, or worldview of something.',
      synonyms: ['model', 'framework', 'archetype', 'pattern'],
      antonyms: ['anomaly', 'exception'],
      nearSynonyms: [
        NearSynonym(
          word: 'framework',
          turkish: 'çerçeve, yapı',
          nuanceNote: 'Framework daha teknik/yapısal bir iskeleti, paradigm ise düşünce biçimini ifade eder.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen],
      frequencyScore: 88,
      difficulty: 'C2',
      pastAppearances: [
        PastAppearance(year: 2023, exam: ExamType.yokdilSosyal, questionType: 'Paragraf'),
        PastAppearance(year: 2021, exam: ExamType.yds, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Artificial intelligence has triggered a major paradigm shift in medical diagnostics.',
          turkish: 'Yapay zeka tıbbi teşhiste büyük bir paradigma (model) değişimini tetikledi.',
          clozeSentence: 'Artificial intelligence has triggered a major _____ shift in medical diagnostics.',
          sourceTag: '2023 YÖKDİL Sosyal',
        ),
      ],
      rootAnalysis: 'para- (yanında) + deigma (örnek, göstermek) → yan yana konulan örnek model',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Eski gözlükler çıkarılıyor 👓',
          'Dünyaya tamamen yeni bir çerçeveden bakılıyor 🔭',
          'PARADIGM SHIFT = Düşünce modelinin kökten değişimi!',
        ],
        visualCueEmoji: '🔭',
        chantRhythmLine: 'Pa-ra-digm shift! Changing the lens, breaking the old pattern again!',
        memoryHookTr: 'Sınavlarda en çok "paradigm shift" (paradigma değişimi) kalıbıyla gelir.',
      ),
    ),
    WordItem(
      id: 'w_inherently',
      word: 'inherently',
      phonetic: '/ɪnˈhɪə.rənt.li/',
      partOfSpeech: PartOfSpeech.adverb,
      turkishMeaning: 'doğası gereği, doğuştan, özünde',
      englishDefinition: 'In a permanent, essential, or characteristic way.',
      synonyms: ['intrinsically', 'naturally', 'essentially', 'innately'],
      antonyms: ['extrinsically', 'externally', 'artificially'],
      nearSynonyms: [
        NearSynonym(
          word: 'intrinsically',
          turkish: 'içsel olarak, özü itibarıyla',
          nuanceNote: 'Akademik metinlerde inherently ile neredeyse birebir değiştirilebilir.',
        ),
      ],
      examTags: [ExamType.yds, ExamType.yokdilSosyal, ExamType.yokdilFen, ExamType.ydt],
      frequencyScore: 91,
      difficulty: 'C1',
      pastAppearances: [
        PastAppearance(year: 2024, exam: ExamType.yds, questionType: 'Zarf Sorusu'),
        PastAppearance(year: 2022, exam: ExamType.yokdilFen, questionType: 'Kelime Sorusu'),
      ],
      examples: [
        ExampleSentence(
          english: 'Deep-sea exploration is inherently risky due to extreme water pressure.',
          turkish: 'Derin deniz keşfi aşırı su basıncı nedeniyle doğası gereği risklidir.',
          clozeSentence: 'Deep-sea exploration is _____ risky due to extreme water pressure.',
          sourceTag: '2024 YDS',
        ),
      ],
      rootAnalysis: 'in- (içinde) + haerere (yapışmak) → içine yapışmış, özünde var olan',
      mnemonic: MnemonicScene(
        storyFrames: [
          'Ateşin sıcak olması dışarıdan eklenmez 🔥',
          'Özünün bir parçasıdır ✨',
          'INHERENTLY = Özünde, doğası gereği!',
        ],
        visualCueEmoji: '🧬',
        chantRhythmLine: 'In-he-rent-ly! Built right into the core, part of its nature forevermore!',
        memoryHookTr: 'In- (içinde) + inherit (miras almak) → doğuştan içinde olan.',
      ),
    ),
  ];

  static List<WordItem> forExam(ExamType exam) {
    final matching = words.where((w) => w.examTags.contains(exam)).toList();
    matching.sort((a, b) => b.frequencyScore.compareTo(a.frequencyScore));
    return matching;
  }

  static WordItem? findById(String id) {
    try {
      return words.firstWhere((w) => w.id == id);
    } catch (_) {
      return null;
    }
  }
}
