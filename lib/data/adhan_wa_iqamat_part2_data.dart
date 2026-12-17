class AdhanIqamatSpecialRuleItem {
  final String id;
  final String occasionHindi;
  final String occasionEnglish;
  final String afterPhraseArabic;
  final String phraseArabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;
  final String ruleNoteHindi;
  final String ruleNoteEnglish;

  const AdhanIqamatSpecialRuleItem({
    required this.id,
    required this.occasionHindi,
    required this.occasionEnglish,
    required this.afterPhraseArabic,
    required this.phraseArabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
    required this.ruleNoteHindi,
    required this.ruleNoteEnglish,
  });
}

class AdhanWaIqamatPart2Data {
  static const int partNumber = 2;
  static const String id = 'adhan_wa_iqamat_part_2';
  static const String sectionTitleHindi = 'अज़ान वा इक़ामत के कलमात';
  static const String sectionTitleEnglish = 'Words of Adhan and Iqamah';
  static const String pageNumberLabel = '132';

  static const String closingTakbirPairArabic =
      'اَللّٰهُ اَكْبَرُ ॰ اَللّٰهُ اَكْبَرُ ॰';
  static const String closingTakbirPairHindi =
      'अल्लाहु अकबर, अल्लाहु अकबर';
  static const String closingTakbirPairEnglish =
      'Allahu Akbar, Allahu Akbar';
  static const String closingTakbirTranslationHindi =
      'तर्जुमा: अल्लाह सबसे बड़ा है, अल्लाह सबसे बड़ा है।';
  static const String closingTakbirTranslationEnglish =
      'Translation: Allah is the Greatest, Allah is the Greatest.';

  static const String closingTahlilArabic = 'لَا اِلٰهَ اِلَّا اللّٰهُ ॰';
  static const String closingTahlilHindi = 'ला इलाहा इल्लल्लाहु';
  static const String closingTahlilEnglish = 'La ilaha illallahu';
  static const String closingTahlilTranslationHindi =
      'तर्जुमा: अल्लाह के सिवा कोई माबूद (इबादत के लायक) नहीं।';
  static const String closingTahlilTranslationEnglish =
      'Translation: There is no deity worthy of worship except Allah.';

  // स्क्रीनशॉट (1797534962736.jpeg / पेज 132) के अनुसार फ़ज्र व इक़ामत के कलमात
  static const List<AdhanIqamatSpecialRuleItem> specialRules =
      <AdhanIqamatSpecialRuleItem>[
    AdhanIqamatSpecialRuleItem(
      id: 'fajr_adhan_as_salatu_khayrum_minan_nawm',
      occasionHindi: 'फ़ज्र की अज़ान',
      occasionEnglish: 'Fajr Adhan',
      afterPhraseArabic: 'حَيَّ عَلَى الْفَلَاحِ ॰',
      phraseArabic: 'اَلصَّلٰوةُ خَيْرٌ مِّنَ النَّوْمِ ॰',
      hindiReading: 'अस-सलातु ख़ैरम् मिनन नौमि',
      englishReading: 'As-salatu khayrum-minan-nawm',
      translationHindi: 'तर्जुमा: नमाज़ नींद से बेहतर है।',
      translationEnglish: 'Translation: Prayer is better than sleep.',
      ruleNoteHindi:
          'फ़ज्र की अज़ान मे حَيَّ عَلَى الْفَلَاحِ के बाद اَلصَّلٰوةُ خَيْرٌ مِّنَ النَّوْمِ भी दो मर्तबा कहना चाहिये',
      ruleNoteEnglish:
          'In the Fajr Adhan, after Hayya \'alal-Falah, recite As-salatu khayrum-minan-nawm twice.',
    ),
    AdhanIqamatSpecialRuleItem(
      id: 'iqamat_qad_qamati_s_salah',
      occasionHindi: 'इक़ामत',
      occasionEnglish: 'Iqamah',
      afterPhraseArabic: 'حَيَّ عَلَى الْفَلَاحِ ॰',
      phraseArabic: 'قَدْ قَامَتِ الصَّلٰوةُ ॰',
      hindiReading: 'क़द क़ामतिस सलातु',
      englishReading: 'Qad qamati-s-salah',
      translationHindi: 'तर्जुमा: बेशक नमाज़ क़ायम हो गई।',
      translationEnglish: 'Translation: Indeed, the prayer has stood up.',
      ruleNoteHindi:
          'और एकामत मे حَيَّ عَلَى الْفَلَاحِ के बाद قَدْ قَامَتِ الصَّلٰوةُ दो मर्तबा कहना चाहिये ।',
      ruleNoteEnglish:
          'And in the Iqamah, after Hayya \'alal-Falah, recite Qad qamati-s-salah twice.',
    ),
  ];
}
