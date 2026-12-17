class NamazOpeningItem {
  final int order;
  final String id;
  final String titleHindi;
  final String titleEnglish;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const NamazOpeningItem({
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

class NamazSanaTawwudhData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String pageNumberLabel = '140';

  // स्क्रीनशॉट (1797535849045.jpeg / पेज 140) के अनुसार सना, तअ़व्वुज़, तस्मिया और तक्बीरे तह़रीमा
  static const List<NamazOpeningItem> items = <NamazOpeningItem>[
    NamazOpeningItem(
      order: 1,
      id: 'namaz_sana',
      titleHindi: 'सना',
      titleEnglish: 'Sana (Opening Supplication)',
      arabic:
          'سُبْحٰنَكَ اللّٰهُمَّ وَبِحَمْدِكَ وَتَبَارَكَ اسْمُكَ وَتَعَالٰى جَدُّكَ وَلَا اِلٰهَ غَيْرُكَ ॰',
      hindiReading:
          'सुबह़ानकल्लाहुम्मा वबिह़मदिका वतबारकस्मुका वतआला जद्दुका वला इलाहा ग़ैरुका',
      englishReading:
          'Subhanakallahumma wa bihamdika wa tabarakasmuka wa ta\'ala jadduka wa la ilaha ghayruk',
      translationHindi:
          'तर्जुमा: ऐ अल्लाह! तू पाक है अपनी तमाम ख़ूबियों के साथ, तेरा नाम बड़ा बरकत वाला है, तेरी शान बहुत बुलंद है, और तेरे सिवा कोई माबूद (इबादत के लायक) नहीं।',
      translationEnglish:
          'Translation: Glory be to You, O Allah, and all praise is due to You. Blessed is Your name, and exalted is Your majesty, and there is no deity worthy of worship besides You.',
    ),
    NamazOpeningItem(
      order: 2,
      id: 'namaz_tawwudh',
      titleHindi: 'तअ़व्वुज़',
      titleEnglish: 'Ta\'awwudh',
      arabic: 'اَعُوْذُ بِاللّٰهِ مِنَ الشَّيْطٰنِ الرَّجِيْمِ ॰',
      hindiReading: 'अऊज़ु बिल्लाहि मिनश शैतानिर्रजीम',
      englishReading: 'A\'udhu billahi minash-shaytanir-rajim',
      translationHindi:
          'तर्जुमा: मैं पनाह माँगता हूँ अल्लाह की, शैतान मर्दूद (धुतकारे हुए) से।',
      translationEnglish:
          'Translation: I seek refuge in Allah from Satan, the accursed.',
    ),
    NamazOpeningItem(
      order: 3,
      id: 'namaz_tasmiyah',
      titleHindi: 'तस्मिया',
      titleEnglish: 'Tasmiyah',
      arabic: 'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ ॰',
      hindiReading: 'बिस्मिल्लाहिर्रह़मानिर्रह़ीम',
      englishReading: 'Bismillahir-rahmanir-rahim',
      translationHindi:
          'तर्जुमा: शुरू करता हूँ अल्लाह के नाम से जो निहायत मेहरबान, बेहद रहम वाला है।',
      translationEnglish:
          'Translation: In the name of Allah, the Most Gracious, the Most Merciful.',
    ),
    NamazOpeningItem(
      order: 4,
      id: 'namaz_takbeer_e_tahrima',
      titleHindi: 'तक्बीरे तह़रीमा',
      titleEnglish: 'Takbeer-e-Tahrima',
      arabic: 'اَللّٰهُ اَكْبَرُ ॰',
      hindiReading: 'अल्लाहु अकबर',
      englishReading: 'Allahu Akbar',
      translationHindi: 'तर्जुमा: अल्लाह सबसे बड़ा है।',
      translationEnglish: 'Translation: Allah is the Greatest.',
    ),
  ];
}
