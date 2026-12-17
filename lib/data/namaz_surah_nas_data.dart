class SurahNasVerseItem {
  final int verseNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const SurahNasVerseItem({
    required this.verseNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazSurahNasData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String surahTitleHindi = 'सूर: नास';
  static const String surahTitleEnglish = 'Surah An-Nas (Mankind)';
  static const String pageNumberLabel = '138';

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

  // स्क्रीनशॉट (1797535486551.jpeg / पेज 138) के अनुसार सूर: नास की आयतें
  static const List<SurahNasVerseItem> verses = <SurahNasVerseItem>[
    SurahNasVerseItem(
      verseNumber: 1,
      id: 'nas_v1_qul_audhu_birabbin_nas',
      arabic: 'قُلْ اَعُوْذُ بِرَبِّ النَّاسِ ۝',
      hindiReading: 'क़ुल अऊज़ु बिरब्बिन नास',
      englishReading: 'Qul a\'udhu birabbin-nas',
      translationHindi:
          'तर्जुमा: (ऐ नबी!) कह दीजिए कि मैं लोगों के रब की पनाह माँगता हूँ।',
      translationEnglish:
          'Translation: Say, "I seek refuge in the Lord of mankind,"',
    ),
    SurahNasVerseItem(
      verseNumber: 2,
      id: 'nas_v2_malikin_nas',
      arabic: 'مَلِكِ النَّاسِ ۝',
      hindiReading: 'मलिकिन नास',
      englishReading: 'Malikin-nas',
      translationHindi:
          'तर्जुमा: जो लोगों का बादशाह (मालिक) है।',
      translationEnglish:
          'Translation: "The Sovereign of mankind,"',
    ),
    SurahNasVerseItem(
      verseNumber: 3,
      id: 'nas_v3_ilahin_nas',
      arabic: 'اِلٰهِ النَّاسِ ۝',
      hindiReading: 'इलाहिन नास',
      englishReading: 'Ilahin-nas',
      translationHindi:
          'तर्जुमा: जो लोगों का सच्चा माबूद (इबादत के लायक) है।',
      translationEnglish:
          'Translation: "The God of mankind,"',
    ),
    SurahNasVerseItem(
      verseNumber: 4,
      id: 'nas_v4_min_sharril_waswasil_khannas',
      arabic: 'مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ۝',
      hindiReading: 'मिन शर्रिल वस्वासिल ख़न्नास',
      englishReading: 'Min sharril-waswasil-khannas',
      translationHindi:
          'तर्जुमा: उस वसवसा डालने वाले (शैतान) के शर से जो (अल्लाह का नाम लेने पर) पीछे हट जाता है।',
      translationEnglish:
          'Translation: "From the evil of the retreating whisperer,"',
    ),
    SurahNasVerseItem(
      verseNumber: 5,
      id: 'nas_v5_alladhi_yuwaswisu_fi_sudurin_nas',
      arabic: 'الَّذِيْ يُوَسْوِسُ فِيْ صُدُوْرِ النَّاسِ ۝',
      hindiReading: 'अल्लज़ी युसविसु फ़ी सुदूरिन नास',
      englishReading: 'Alladhi yuwaswisu fi sudurin-nas',
      translationHindi:
          'तर्जुमा: जो लोगों के सीनों में वसवसा डालता है।',
      translationEnglish:
          'Translation: "Who whispers [evil] into the breasts of mankind,"',
    ),
    SurahNasVerseItem(
      verseNumber: 6,
      id: 'nas_v6_minal_jinnati_wan_nas',
      arabic: 'مِنَ الْجِنَّةِ وَالنَّاسِ ۝',
      hindiReading: 'मिनल जिन्नति वन नास',
      englishReading: 'Minal-jinnati wan-nas',
      translationHindi:
          'तर्जुमा: चाहे वह जिन्नों में से हो या इंसानों में से।',
      translationEnglish:
          'Translation: "From among the jinn and mankind."',
    ),
  ];
}
