class SurahKafirunVerseItem {
  final int verseNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const SurahKafirunVerseItem({
    required this.verseNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazSurahKafirunData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String surahTitleHindi = 'सूर: काफ़िरून';
  static const String surahTitleEnglish = 'Surah Al-Kafirun (The Disbelievers)';
  static const String pageNumberLabel = '136';

  // तस्मिया (Tasmiyah / Bismillah)
  static const String tasmiyahArabic =
      'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ ॰';
  static const String tasmiyahHindiReading =
      'बिस्मिल्लाहिर्रह़मानिर्रह़ीम';
  static const String tasmiyahEnglishReading =
      'Bismillahir-rahmanir-rahim';
  static const String tasmiyahTranslationHindi =
      'तर्जुमा: शुरू करता हूँ अल्लाह के नाम से जो निहायत मेहरबान, बेहद रहम वाला है।';
  static const String tasmiyahTranslationEnglish =
      'Translation: In the name of Allah, the Most Gracious, the Most Merciful.';

  // स्क्रीनशॉट (1797535331462.jpeg / पेज 136) के अनुसार सूर: काफ़िरून की आयतें
  static const List<SurahKafirunVerseItem> verses = <SurahKafirunVerseItem>[
    SurahKafirunVerseItem(
      verseNumber: 1,
      id: 'kafirun_v1_qul_ya_ayyuhal_kafirun',
      arabic: 'قُلْ يٰٓاَيُّهَا الْكٰفِرُوْنَ ۝',
      hindiReading: 'क़ुल या अय्युहल काफ़िरून',
      englishReading: 'Qul ya ayyuhal-kafirun',
      translationHindi:
          'तर्जुमा: (ऐ नबी!) कह दीजिए कि ऐ काफ़िरो!',
      translationEnglish:
          'Translation: Say, "O disbelievers,"',
    ),
    SurahKafirunVerseItem(
      verseNumber: 2,
      id: 'kafirun_v2_la_abudu_ma_tabudun',
      arabic: 'لَآ اَعْبُدُ مَا تَعْبُدُوْنَ ۝',
      hindiReading: 'ला अअबुदु मा तअबुदून',
      englishReading: 'La a\'budu ma ta\'budun',
      translationHindi:
          'तर्जुमा: मैं उनकी इबादत नहीं करता जिनकी तुम इबादत करते हो।',
      translationEnglish:
          'Translation: "I do not worship what you worship."',
    ),
    SurahKafirunVerseItem(
      verseNumber: 3,
      id: 'kafirun_v3_wa_la_antum_abiduna_ma_abudu',
      arabic: 'وَلَآ اَنْتُمْ عٰبِدُوْنَ مَآ اَعْبُدُ ۝',
      hindiReading: 'वला अन्तुम आबिदून मा अअबुदु',
      englishReading: 'Wa la antum \'abiduna ma a\'bud',
      translationHindi:
          'तर्जुमा: और न तुम उसकी इबादत करने वाले हो जिसकी मैं इबादत करता हूँ।',
      translationEnglish:
          'Translation: "Nor are you worshippers of what I worship."',
    ),
    SurahKafirunVerseItem(
      verseNumber: 4,
      id: 'kafirun_v4_wa_la_ana_abidum_ma_abadtum',
      arabic: 'وَلَآ اَنَا عَابِدٌ مَّا عَبَدْتُّمْ ۝',
      hindiReading: 'वला अना आबिदुम मा अबदत्तुम',
      englishReading: 'Wa la ana \'abidum-ma \'abadtum',
      translationHindi:
          'तर्जुमा: और न मैं उनकी इबादत करने वाला हूँ जिनकी तुमने इबादत की है।',
      translationEnglish:
          'Translation: "Nor will I be a worshipper of what you worship."',
    ),
    SurahKafirunVerseItem(
      verseNumber: 5,
      id: 'kafirun_v5_wa_la_antum_abiduna_ma_abudu',
      arabic: 'وَلَآ اَنْتُمْ عٰبِدُوْنَ مَآ اَعْبُدُ ۝',
      hindiReading: 'वला अन्तुम आबिदून मा अअबुदु',
      englishReading: 'Wa la antum \'abiduna ma a\'bud',
      translationHindi:
          'तर्जुमा: और न तुम उसकी इबादत करने वाले हो जिसकी मैं इबादत करता हूँ।',
      translationEnglish:
          'Translation: "Nor are you worshippers of what I worship."',
    ),
    SurahKafirunVerseItem(
      verseNumber: 6,
      id: 'kafirun_v6_lakum_dinukum_wa_liya_din',
      arabic: 'لَكُمْ دِيْنُكُمْ وَلِيَ دِيْنِ ۝',
      hindiReading: 'लकुम दीनुकुम वलिया दीन',
      englishReading: 'Lakum dinukum wa liya din',
      translationHindi:
          'तर्जुमा: तुम्हारे लिए तुम्हारा दीन है और मेरे लिए मेरा दीन।',
      translationEnglish:
          'Translation: "For you is your religion, and for me is my religion."',
    ),
  ];
}
