class AyatQaydaPart1Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String stopNoteHindi;
  final String stopNoteEnglish;

  const AyatQaydaPart1Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.stopNoteHindi,
    required this.stopNoteEnglish,
  });
}

class AyatKarneKeQaydePart1Data {
  static const String lessonTitleHindi = 'आयत करने के क़ायदे (भाग 1)';
  static const String lessonTitleEnglish = 'Rules of Stopping at Ayah (Part 1)';
  static const String pageNumberLabel = '93';

  static const String ruleSummaryHindi =
      'आयत या वक़्फ़ के चिह्न (॰) पर ठहरते समय आख़िरी हर्फ़ की हरकत को साकिन करके आवाज़ रोक दी जाती है।';

  static const String ruleSummaryEnglish =
      'When stopping at an Ayah or pause sign (॰), the final letter is rendered sakin (resting) and the voice is paused.';

  // स्क्रीनशॉट (1000197418.jpg / पेज 93) के अनुसार ऊपर से नीचे सभी 4 आयतें
  static const List<AyatQaydaPart1Item> items = <AyatQaydaPart1Item>[
    AyatQaydaPart1Item(
      id: 'p1_a1_audhu_billahi',
      arabic: 'اَعُوذُ بِاللّٰهِ مِنَ الشَّيْطٰنِ الرَّجِيمِ ॰',
      hindiReading: 'अऊज़ु बिल्लाहि मिनशशैता निर्रजीम',
      englishReading: 'A\'udhu Billahi Minash-Shaytanir-Rajim',
      stopNoteHindi: 'आख़िरी मीम (مِ) को ठहरने पर साकिन (مْ) पढ़ेंगे।',
      stopNoteEnglish: 'Final Mim (مِ) becomes sakin upon stopping.',
    ),
    AyatQaydaPart1Item(
      id: 'p1_a2_bismillahi',
      arabic: 'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيمِ ॰',
      hindiReading: 'बिस्मिल्लाहिर्रह़मानिर्रह़ीम',
      englishReading: 'Bismillahir-Rahmanir-Rahim',
      stopNoteHindi: 'आख़िरी मीम (مِ) को ठहरने पर साकिन (مْ) पढ़ेंगे।',
      stopNoteEnglish: 'Final Mim (مِ) becomes sakin upon stopping.',
    ),
    AyatQaydaPart1Item(
      id: 'p1_a3_alhamdu_lillahi',
      arabic: 'اَلْحَمْدُ لِلّٰهِ رَبِّ الْعٰلَمِينَ ॰',
      hindiReading: 'अलह़मदु लिल्लाहि रब्बिल आलमीन',
      englishReading: 'Alhamdu Lillahi Rabbil-\'Alamin',
      stopNoteHindi: 'आख़िरी नून (نَ) को ठहरने पर साकिन (نْ) पढ़ेंगे।',
      stopNoteEnglish: 'Final Nun (نَ) becomes sakin upon stopping.',
    ),
    AyatQaydaPart1Item(
      id: 'p1_a4_iyyaka_nabudu',
      arabic: 'اِيَّاكَ نَعْبُدُ وَاِيَّاكَ نَسْتَعِينُ ॰',
      hindiReading: 'इय्याका नअबुदु वइय्याका नस्तईन',
      englishReading: 'Iyyaka Na\'budu Wa Iyyaka Nasta\'in',
      stopNoteHindi: 'आख़िरी नून (نُ) को ठहरने पर साकिन (نْ) पढ़ेंगे।',
      stopNoteEnglish: 'Final Nun (نُ) becomes sakin upon stopping.',
    ),
  ];
}
