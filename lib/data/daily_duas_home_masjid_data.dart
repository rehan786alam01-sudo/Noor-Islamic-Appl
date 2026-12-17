class HomeMasjidDuaItem {
  final int order;
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const HomeMasjidDuaItem({
    required this.order,
    required this.id,
    required this.titleHindi,
    required this.titleEnglish,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class DailyDuasHomeMasjidData {
  static const String sectionTitleHindi = 'दुआ';
  static const String sectionTitleEnglish = 'Daily Duas';
  static const String pageNumberLabel = '147';

  // स्क्रीनशॉट (1797536674845.jpeg / पेज 147) के अनुसार घर व मस्जिद की दुआएँ
  static const List<HomeMasjidDuaItem> duas = <HomeMasjidDuaItem>[
    HomeMasjidDuaItem(
      order: 1,
      id: 'dua_leaving_home',
      titleHindi: 'जब घर से निकले तो ये दुआ पढ़े।',
      titleEnglish: 'Recite this dua when leaving the house.',
      arabic: 'بِسْمِ اللّٰهِ تَوَكَّلْتُ عَلَى اللّٰهِ لَا حَوْلَ وَلَا قُوَّةَ اِلَّا بِاللّٰهِ',
      hindiReading: 'बिस्मिल्लाहि तवक्कलतु अलल्लाहि ला ह़ौला वला क़ुव्वता इल्ला बिल्लाह',
      englishReading: 'Bismillahi tawakkaltu \'alallahi la hawla wa la quwwata illa billah',
      translationHindi:
          'तर्जुमा: अल्लाह के नाम से, मैंने अल्लाह पर भरोसा किया; न (गुनाहों से बचने की) ताकत है और न (नेकी करने की) क़ुव्वत मगर अल्लाह की मदद से।',
      translationEnglish:
          'Translation: In the name of Allah, I place my trust in Allah; there is no power and no strength except through Allah.',
    ),
    HomeMasjidDuaItem(
      order: 2,
      id: 'dua_entering_masjid',
      titleHindi: 'जब मस्जिद में दाख़िल हो तो ये दुआ पढ़े।',
      titleEnglish: 'Recite this dua when entering the masjid.',
      arabic: 'اَللّٰهُمَّ افْتَحْ لِيْ اَبْوَابَ رَحْمَتِكَ',
      hindiReading: 'अल्लाहुम्मा इफ़तह़ ली अबवाबा रह़मतिका',
      englishReading: 'Allahumma-ftah li abwaba rahmatik',
      translationHindi:
          'तर्जुमा: ऐ अल्लाह! मेरे लिए अपनी रहमत के दरवाज़े खोल दे।',
      translationEnglish:
          'Translation: O Allah, open for me the doors of Your mercy.',
    ),
    HomeMasjidDuaItem(
      order: 3,
      id: 'dua_leaving_masjid',
      titleHindi: 'जब मस्जिद से निकले तो ये दुआ पढ़े।',
      titleEnglish: 'Recite this dua when leaving the masjid.',
      arabic: 'اَللّٰهُمَّ اِنِّيْ اَسْأَلُكَ مِنْ فَضْلِكَ',
      hindiReading: 'अल्लाहुम्मा इन्नी असअलुका मिन फ़ज़लिका',
      englishReading: 'Allahumma inni as\'aluka min fadlik',
      translationHindi:
          'तर्जुमा: ऐ अल्लाह! बेशक मैं तुझसे तेरा फ़ज़्ल (मेहरबानी व रोज़ी) माँगता हूँ।',
      translationEnglish:
          'Translation: O Allah, indeed I ask You of Your grace and bounty.',
    ),
  ];
}
