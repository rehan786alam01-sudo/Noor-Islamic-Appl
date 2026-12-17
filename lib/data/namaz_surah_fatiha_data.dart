class SurahFatihaVerseItem {
  final int verseNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const SurahFatihaVerseItem({
    required this.verseNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazSurahFatihaData {
  static const String sectionTitleHindi = 'नमाज़';
  static const String sectionTitleEnglish = 'Salah / Namaz';
  static const String surahTitleHindi = 'सूर: फ़ातिहा';
  static const String surahTitleEnglish = 'Surah Al-Fatiha (The Opening)';
  static const String pageNumberLabel = '134';

  // ताऊज़ (Ta'awwudh)
  static const String tawwudhArabic =
      'اَعُوْذُ بِاللّٰهِ مِنَ الشَّيْطٰنِ الرَّجِيْمِ ॰';
  static const String tawwudhHindiReading =
      'अऊज़ु बिल्लाहि मिनश शैतानिर्रजीम';
  static const String tawwudhEnglishReading =
      'A\'udhu billahi minash-shaytanir-rajim';
  static const String tawwudhTranslationHindi =
      'तर्जुमा: मैं पनाह माँगता हूँ अल्लाह की, शैतान मर्दूद (धुतकारे हुए) से।';
  static const String tawwudhTranslationEnglish =
      'Translation: I seek refuge in Allah from Satan, the accursed.';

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

  // स्क्रीनशॉट (1797535066001.jpeg / पेज 134) के अनुसार सूर: फ़ातिहा की आयतें
  static const List<SurahFatihaVerseItem> verses = <SurahFatihaVerseItem>[
    SurahFatihaVerseItem(
      verseNumber: 1,
      id: 'fatiha_v1_alhamdu',
      arabic: 'اَلْحَمْدُ لِلّٰهِ رَبِّ الْعٰلَمِيْنَ ۝',
      hindiReading: 'अलह़मदु लिल्लाहि रब्बिल आलमीन',
      englishReading: 'Al-hamdu lillahi rabbil-\'alamin',
      translationHindi:
          'तर्जुमा: तमाम तारीफ़ें अल्लाह ही के लिए हैं जो तमाम जहानों का परवरदिगार (पालनहार) है।',
      translationEnglish:
          'Translation: All praise is due to Allah, Lord of all the worlds.',
    ),
    SurahFatihaVerseItem(
      verseNumber: 2,
      id: 'fatiha_v2_ar_rahmanir_rahim',
      arabic: 'الرَّحْمٰنِ الرَّحِيْمِ ۝',
      hindiReading: 'अर्रह़मानिर्रह़ीम',
      englishReading: 'Ar-rahmanir-rahim',
      translationHindi:
          'तर्जुमा: निहायत मेहरबान, बेहद रहम वाला है।',
      translationEnglish:
          'Translation: The Most Gracious, the Most Merciful.',
    ),
    SurahFatihaVerseItem(
      verseNumber: 3,
      id: 'fatiha_v3_maliki_yawmid_din',
      arabic: 'مٰلِكِ يَوْمِ الدِّيْنِ ۝',
      hindiReading: 'मालिकि यौमिद दीन',
      englishReading: 'Maliki yawmid-din',
      translationHindi:
          'तर्जुमा: बदला मिलने के दिन (क़यामत) का मालिक है।',
      translationEnglish:
          'Translation: Master of the Day of Judgment.',
    ),
    SurahFatihaVerseItem(
      verseNumber: 4,
      id: 'fatiha_v4_iyyaka_nabudu',
      arabic: 'اِيَّاكَ نَعْبُدُ وَاِيَّاكَ نَسْتَعِيْنُ ۝',
      hindiReading: 'इय्याका नअबुदु वइय्याका नस्तईन',
      englishReading: 'Iyyaka na\'budu wa iyyaka nasta\'in',
      translationHindi:
          'तर्जुमा: हम तेरी ही इबादत करते हैं और तुझ ही से मदद चाहते हैं।',
      translationEnglish:
          'Translation: You alone we worship, and You alone we ask for help.',
    ),
    SurahFatihaVerseItem(
      verseNumber: 5,
      id: 'fatiha_v5_ihdinas_siratal_mustaqim',
      arabic: 'اِهْدِنَا الصِّرَاطَ الْمُسْتَقِيْمَ ۝',
      hindiReading: 'इहदिनस सिरात़ल मुस्तक़ीम',
      englishReading: 'Ihdinas-siratal-mustaqim',
      translationHindi:
          'तर्जुमा: हमें सीधा रास्ता दिखा।',
      translationEnglish:
          'Translation: Guide us to the straight path.',
    ),
    SurahFatihaVerseItem(
      verseNumber: 6,
      id: 'fatiha_v6_siratal_ladhina_an_amta',
      arabic: 'صِرَاطَ الَّذِيْنَ اَنْعَمْتَ عَلَيْهِمْ ۝',
      hindiReading: 'सिरात़ल लज़ीना अनअमता अलैह़िम',
      englishReading: 'Siratal-ladhina an\'amta \'alayhim',
      translationHindi:
          'तर्जुमा: उन लोगों का रास्ता जिन पर तूने इनाम (नेमत) फ़रमाया।',
      translationEnglish:
          'Translation: The path of those upon whom You have bestowed favor.',
    ),
    SurahFatihaVerseItem(
      verseNumber: 7,
      id: 'fatiha_v7_ghayril_maghdubi',
      arabic: 'غَيْرِ الْمَغْضُوْبِ عَلَيْهِمْ وَلَا الضَّاۤلِّيْنَ ۝',
      hindiReading: 'ग़ैरिल मग़द़ूबि अलैह़िम वलद़ द़ाल्लीन',
      englishReading: 'Ghayril-maghdubi \'alayhim wa lad-dallin',
      translationHindi:
          'तर्जुमा: न कि उन लोगों का जिन पर ग़ज़ब किया गया और न बहके हुओं का।',
      translationEnglish:
          'Translation: Not of those who have evoked anger or of those who are astray.',
    ),
  ];
}
