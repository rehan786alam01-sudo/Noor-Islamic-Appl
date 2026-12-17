class NamazPostureDhikrItem {
  final int order;
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String? instructionHindi;
  final String? instructionEnglish;
  final int? recommendedRepeatCount;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const NamazPostureDhikrItem({
    required this.order,
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    this.instructionHindi,
    this.instructionEnglish,
    this.recommendedRepeatCount,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazRukuSujudData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String pageNumberLabel = '141';

  // स्क्रीनशॉट (पेज 141) के अनुसार रुकूअ, तस्मीअ़, तहमीद व सज्दे की तस्बीह
  static const List<NamazPostureDhikrItem> items = <NamazPostureDhikrItem>[
    NamazPostureDhikrItem(
      order: 1,
      id: 'namaz_ruku_tasbih',
      titleHindi: 'रुकूअ',
      titleEnglish: 'Ruku (Bowing)',
      instructionHindi: 'रुकूअ में तीन बार कहें',
      instructionEnglish: 'Say three times in Ruku',
      recommendedRepeatCount: 3,
      arabic: 'سُبْحٰنَ رَبِّيَ الْعَظِيْمِ ॰',
      hindiReading: 'सुबह़ाना रब्बियल अज़ीम',
      englishReading: 'Subhana Rabbiyal-\'Azim',
      translationHindi:
          'तर्जुमा: पाक है मेरा रब जो बड़ी अज़मत (शान) वाला है।',
      translationEnglish:
          'Translation: Glory be to my Lord, the Most Great.',
    ),
    NamazPostureDhikrItem(
      order: 2,
      id: 'namaz_tasmi',
      titleHindi: 'तस्मीअ़',
      titleEnglish: 'Tasmi\' (Rising from Ruku)',
      arabic: 'سَمِعَ اللّٰهُ لِمَنْ حَمِدَهٗ ॰',
      hindiReading: 'समिअल्लाहु लिमन ह़मिदह',
      englishReading: 'Sami\'allahu liman hamidah',
      translationHindi:
          'तर्जुमा: अल्लाह ने सुन लिया उस शख्स की बात जिसने उसकी तारीफ़ की।',
      translationEnglish:
          'Translation: Allah hears whoever praises Him.',
    ),
    NamazPostureDhikrItem(
      order: 3,
      id: 'namaz_tahmid',
      titleHindi: 'तहमीद',
      titleEnglish: 'Tahmid (Praise after Rising)',
      arabic: 'رَبَّنَا لَكَ الْحَمْدُ ॰',
      hindiReading: 'रब्बना लकल ह़मद',
      englishReading: 'Rabbana lakal-hamd',
      translationHindi:
          'तर्जुमा: ऐ हमारे रब! तेरे ही लिए तमाम तारीफ़ है।',
      translationEnglish:
          'Translation: Our Lord, to You belongs all praise.',
    ),
    NamazPostureDhikrItem(
      order: 4,
      id: 'namaz_sajdah_tasbih',
      titleHindi: 'सज्दे में तस्बीह',
      titleEnglish: 'Tasbih in Sajdah (Prostration)',
      instructionHindi: 'सज्दे में तीन बार पढ़िए।',
      instructionEnglish: 'Recite three times in Sajdah.',
      recommendedRepeatCount: 3,
      arabic: 'سُبْحٰنَ رَبِّيَ الْاَعْلٰى ॰',
      hindiReading: 'सुबह़ाना रब्बियल आ़ला',
      englishReading: 'Subhana Rabbiyal-A\'la',
      translationHindi:
          'तर्जुमा: पाक है मेरा रब जो सबसे बुलंद (आ़ला) है।',
      translationEnglish:
          'Translation: Glory be to my Lord, the Most High.',
    ),
  ];
}
