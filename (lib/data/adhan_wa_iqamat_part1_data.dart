class AdhanPhraseItem {
  final String id;
  final int order;
  final int repeatCountShownOnPage;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String translationHindi;
  final String translationEnglish;

  const AdhanPhraseItem({
    required this.id,
    required this.order,
    required this.repeatCountShownOnPage,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.translationHindi,
    required this.translationEnglish,
  });
}

class AdhanWaIqamatPart1Data {
  static const int partNumber = 1;
  static const String id = 'adhan_wa_iqamat_part_1';
  static const String sectionTitleHindi = 'अज़ान वा इक़ामत के कलमात';
  static const String sectionTitleEnglish = 'Words of Adhan and Iqamah';
  static const String pageNumberLabel = '131';

  static const String introNoteHindi =
      'इस पृष्ठ (पेज 131) पर अज़ान के प्रमुख कलमात दो-दो पंक्तियों में दिए गए हैं।';
  static const String introNoteEnglish =
      'This page (Page 131) presents key phrases of the Adhan arranged across two lines each.';

  // स्क्रीनशॉट (1797534526344.jpeg / पेज 131) के अनुसार कलमात, उच्चारण व तर्जुमा
  static const List<AdhanPhraseItem> phrases = <AdhanPhraseItem>[
    AdhanPhraseItem(
      id: 'adhan_takbir_pair',
      order: 1,
      repeatCountShownOnPage: 2,
      arabic: 'اَللّٰهُ اَكْبَرُ ॰ اَللّٰهُ اَكْبَرُ ॰',
      hindiReading: 'अल्लाहु अकबर, अल्लाहु अकबर',
      englishReading: 'Allahu Akbar, Allahu Akbar',
      translationHindi:
          'तर्जुमा: अल्लाह सबसे बड़ा है, अल्लाह सबसे बड़ा है।',
      translationEnglish:
          'Translation: Allah is the Greatest, Allah is the Greatest.',
    ),
    AdhanPhraseItem(
      id: 'adhan_shahadat_tawhid',
      order: 2,
      repeatCountShownOnPage: 2,
      arabic: 'اَشْهَدُ اَنْ لَّا اِلٰهَ اِلَّا اللّٰهُ ॰',
      hindiReading: 'अश-हदु अल्ला इल्लाहा इल्लल्लाहु',
      englishReading: 'Ash-hadu alla ilaha illallahu',
      translationHindi:
          'तर्जुमा: मैं गवाही देता हूँ कि अल्लाह के सिवा कोई माबूद (इबादत के लायक) नहीं।',
      translationEnglish:
          'Translation: I bear witness that there is no deity worthy of worship except Allah.',
    ),
    AdhanPhraseItem(
      id: 'adhan_shahadat_risalat',
      order: 3,
      repeatCountShownOnPage: 2,
      arabic: 'اَشْهَدُ اَنَّ مُحَمَّدًا رَّسُولُ اللّٰهِ ॰',
      hindiReading: 'अश-हदु अन्ना मुहम्मदन रसूलुल्लाहि',
      englishReading: 'Ash-hadu anna Muhammadan Rasulullah',
      translationHindi:
          'तर्जुमा: मैं गवाही देता हूँ कि (हज़रत) मुहम्मद सलल्लाहो अलैहि वसल्लम अल्लाह के रसूल हैं।',
      translationEnglish:
          'Translation: I bear witness that Muhammad (peace and blessings be upon him) is the Messenger of Allah.',
    ),
    AdhanPhraseItem(
      id: 'adhan_hayya_alas_salah',
      order: 4,
      repeatCountShownOnPage: 2,
      arabic: 'حَيَّ عَلَى الصَّلٰوةِ ॰',
      hindiReading: 'ह़य्य अलस सलाति',
      englishReading: 'Hayya \'alas-Salah',
      translationHindi:
          'तर्जुमा: नमाज़ की तरफ़ आओ।',
      translationEnglish:
          'Translation: Come to prayer.',
    ),
    AdhanPhraseItem(
      id: 'adhan_hayya_alal_falah',
      order: 5,
      repeatCountShownOnPage: 2,
      arabic: 'حَيَّ عَلَى الْفَلَاحِ ॰',
      hindiReading: 'ह़य्य अलल फ़लाहि',
      englishReading: 'Hayya \'alal-Falah',
      translationHindi:
          'तर्जुमा: कामयाबी (सफ़लता) की तरफ़ आओ।',
      translationEnglish:
          'Translation: Come to success.',
    ),
  ];
}
