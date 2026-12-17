class SurahIkhlasVerseItem {
  final int verseNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const SurahIkhlasVerseItem({
    required this.verseNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazSurahIkhlasData {
  static const String sectionTitleHindi = 'नमाज़';
  static const String sectionTitleEnglish = 'Salah / Namaz';
  static const String surahTitleHindi = 'सूर: इख़्लास';
  static const String surahTitleEnglish = 'Surah Al-Ikhlas (Purity of Faith)';
  static const String pageNumberLabel = '135';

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

  // स्क्रीनशॉट (1797535249004.jpeg / पेज 135) के अनुसार सूर: इख़्लास की आयतें
  static const List<SurahIkhlasVerseItem> verses = <SurahIkhlasVerseItem>[
    SurahIkhlasVerseItem(
      verseNumber: 1,
      id: 'ikhlas_v1_qul_huwallahu_ahad',
      arabic: 'قُلْ هُوَ اللّٰهُ اَحَدٌ ۝',
      hindiReading: 'क़ुल ह़ुवल्लाहु अह़द',
      englishReading: 'Qul huwallahu ahad',
      translationHindi:
          'तर्जुमा: (ऐ नबी!) कह दीजिए कि वह अल्लाह एक है।',
      translationEnglish:
          'Translation: Say, "He is Allah, [who is] One."',
    ),
    SurahIkhlasVerseItem(
      verseNumber: 2,
      id: 'ikhlas_v2_allahus_samad',
      arabic: 'اَللّٰهُ الصَّمَدُ ۝',
      hindiReading: 'अल्लाहुस समद',
      englishReading: 'Allahus-samad',
      translationHindi:
          'तर्जुमा: अल्लाह बेनियाज़ है (हर चीज़ उसी की मोहताज है और वह किसी का मोहताज नहीं)।',
      translationEnglish:
          'Translation: Allah, the Eternal Refuge (on whom all depend, while He depends on none).',
    ),
    SurahIkhlasVerseItem(
      verseNumber: 3,
      id: 'ikhlas_v3_lam_yalid_wa_lam_yulad',
      arabic: 'لَمْ يَلِدْ وَلَمْ يُوْلَدْ ۝',
      hindiReading: 'लम यलिद वलम यूलद',
      englishReading: 'Lam yalid wa lam yulad',
      translationHindi:
          'तर्जुमा: न उसकी कोई औलाद है और न वह किसी से पैदा हुआ है।',
      translationEnglish:
          'Translation: He neither begets nor is born.',
    ),
    SurahIkhlasVerseItem(
      verseNumber: 4,
      id: 'ikhlas_v4_wa_lam_yakun_lahu_kufuwan_ahad',
      arabic: 'وَلَمْ يَكُنْ لَّهٗ كُفُوًا اَحَدٌ ۝',
      hindiReading: 'वलम यकुल्लह़ू कुफ़ुवन अह़द',
      englishReading: 'Wa lam yakun lahu kufuwan ahad',
      translationHindi:
          'तर्जुमा: और न उसके बराबर (हमसर) कोई है।',
      translationEnglish:
          'Translation: Nor is there to Him any equivalent.',
    ),
  ];
}
