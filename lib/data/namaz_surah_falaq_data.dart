class SurahFalaqVerseItem {
  final int verseNumber;
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const SurahFalaqVerseItem({
    required this.verseNumber,
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class NamazSurahFalaqData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String surahTitleHindi = 'सूर: फ़लक़';
  static const String surahTitleEnglish = 'Surah Al-Falaq (The Daybreak)';
  static const String pageNumberLabel = '137';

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

  // स्क्रीनशॉट (1797535414123.jpeg / पेज 137) के अनुसार सूर: फ़लक़ की आयतें
  static const List<SurahFalaqVerseItem> verses = <SurahFalaqVerseItem>[
    SurahFalaqVerseItem(
      verseNumber: 1,
      id: 'falaq_v1_qul_audhu_birabbil_falaq',
      arabic: 'قُلْ اَعُوْذُ بِرَبِّ الْفَلَقِ ۝',
      hindiReading: 'क़ुल अऊज़ु बिरब्बिल फ़लक़',
      englishReading: 'Qul a\'udhu birabbil-falaq',
      translationHindi:
          'तर्जुमा: (ऐ नबी!) कह दीजिए कि मैं सुबह (फ़ज्र) के रब की पनाह माँगता हूँ।',
      translationEnglish:
          'Translation: Say, "I seek refuge in the Lord of daybreak,"',
    ),
    SurahFalaqVerseItem(
      verseNumber: 2,
      id: 'falaq_v2_min_sharri_ma_khalaq',
      arabic: 'مِنْ شَرِّ مَا خَلَقَ ۝',
      hindiReading: 'मिन शर्रि मा ख़लक़',
      englishReading: 'Min sharri ma khalaq',
      translationHindi:
          'तर्जुमा: हर उस चीज़ के शर (बुराई) से जो उसने पैदा की है।',
      translationEnglish:
          'Translation: "From the evil of that which He created,"',
    ),
    SurahFalaqVerseItem(
      verseNumber: 3,
      id: 'falaq_v3_wa_min_sharri_ghasiqin_idha_waqab',
      arabic: 'وَمِنْ شَرِّ غَاسِقٍ اِذَا وَقَبَ ۝',
      hindiReading: 'वमिन शर्रि ग़ासिक़िन इज़ा वक़ब',
      englishReading: 'Wa min sharri ghasiqin idha waqab',
      translationHindi:
          'तर्जुमा: और अंधेरी रात के शर से जब वह छा जाए।',
      translationEnglish:
          'Translation: "And from the evil of darkness when it settles,"',
    ),
    SurahFalaqVerseItem(
      verseNumber: 4,
      id: 'falaq_v4_wa_min_sharri_naffathati_fil_uqad',
      arabic: 'وَمِنْ شَرِّ النَّفّٰثٰتِ فِي الْعُقَدِ ۝',
      hindiReading: 'वमिन शर्रिन नफ़्फ़ासाति फ़िल उक़द',
      englishReading: 'Wa min sharri-n-naffathati fil-\'uqad',
      translationHindi:
          'तर्जुमा: और गाँठों में फूँक मारने वाली जादूगरनियों के शर से।',
      translationEnglish:
          'Translation: "And from the evil of the blowers in knots,"',
    ),
    SurahFalaqVerseItem(
      verseNumber: 5,
      id: 'falaq_v5_wa_min_sharri_hasidin_idha_hasad',
      arabic: 'وَمِنْ شَرِّ حَاسِدٍ اِذَا حَسَدَ ۝',
      hindiReading: 'वमिन शर्रि ह़ासिदिन इज़ा ह़सद',
      englishReading: 'Wa min sharri hasidin idha hasad',
      translationHindi:
          'तर्जुमा: और हसद करने वाले के शर से जब वह हसद करे।',
      translationEnglish:
          'Translation: "And from the evil of an envier when he envies."',
    ),
  ];
}
