class DuroodSharifLineItem {
  final int lineNumber;
  final String id;
  final String partLabelHindi;
  final String partLabelEnglish;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String meaningHindi;
  final String meaningEnglish;

  const DuroodSharifLineItem({
    required this.lineNumber,
    required this.id,
    required this.partLabelHindi,
    required this.partLabelEnglish,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.meaningHindi,
    required this.meaningEnglish,
  });
}

class NamazDuroodSharifData {
  static const String sectionTitleHindi = 'नमाज़ ...';
  static const String sectionTitleEnglish = 'Salah / Namaz...';
  static const String titleHindi = 'दरूद शरीफ़';
  static const String titleEnglish = 'Durood Sharif';
  static const String pageNumberLabel = '143';

  static const String overviewHindi =
      'इस पेज (143) पर दरूद शरीफ़ दो हिस्सों में दिया गया है: पहले हिस्से में रहमत की दुआ और दूसरे हिस्से में बरकत की दुआ शामिल है, और दोनों के आख़िर में अल्लाह की हम्द व बुज़ुर्गी बयान की गई है।';
  static const String overviewEnglish =
      'Page 143 presents Durood Sharif in two parts: the first supplicates for rahmah (blessings/mercy) and the second supplicates for barakah (abundance/blessings), with both concluding on Allah\'s praise and majesty.';

  // पेज 143 के अनुसार पंक्तिवार अरबी, उच्चारण और भावार्थ
  static const List<DuroodSharifLineItem> lines = <DuroodSharifLineItem>[
    DuroodSharifLineItem(
      lineNumber: 1,
      id: 'durood_p143_l1_rahmah_salutation',
      partLabelHindi: 'हिस्सा 1 • पंक्ति 1',
      partLabelEnglish: 'Part 1 • Line 1',
      arabic: 'اَللّٰهُمَّ صَلِّ عَلٰى مُحَمَّدٍ وَّعَلٰى اٰلِ',
      hindiReading: 'अल्लाहुम्मा सल्लि अला मुहम्मदिन वअला आलि',
      englishReading: 'Allahumma salli \'ala Muhammadin wa \'ala ali',
      meaningHindi:
          'भावार्थ: ऐ अल्लाह! हमारे नबी और उनके परिवार पर रहमत भेज।',
      meaningEnglish:
          'Meaning: O Allah, send blessings upon our Prophet and his family.',
    ),
    DuroodSharifLineItem(
      lineNumber: 2,
      id: 'durood_p143_l2_like_ibrahim',
      partLabelHindi: 'हिस्सा 1 • पंक्ति 2',
      partLabelEnglish: 'Part 1 • Line 2',
      arabic: 'مُحَمَّدٍ كَمَا صَلَّيْتَ عَلٰى اِبْرٰهِيْمَ',
      hindiReading: 'मुहम्मदिन कमा सल्लैता अला इब्राहीमा',
      englishReading: 'Muhammadin kama sallayta \'ala Ibrahima',
      meaningHindi:
          'भावार्थ: जैसे तूने हज़रत इब्राहीम पर रहमत भेजी।',
      meaningEnglish:
          'Meaning: Just as You sent blessings upon Ibrahim.',
    ),
    DuroodSharifLineItem(
      lineNumber: 3,
      id: 'durood_p143_l3_family_and_praise',
      partLabelHindi: 'हिस्सा 1 • पंक्ति 3',
      partLabelEnglish: 'Part 1 • Line 3',
      arabic: 'وَعَلٰى اٰلِ اِبْرٰهِيْمَ اِنَّكَ حَمِيْدٌ مَّجِيْدٌ ॰',
      hindiReading: 'वअला आलि इब्राहीमा इन्नका ह़मीदुम मजीद',
      englishReading: 'Wa \'ala ali Ibrahima innaka Hamidum-Majid',
      meaningHindi:
          'भावार्थ: और उनके परिवार पर भी; बेशक तू हम्द (तारीफ़) वाला और बुज़ुर्ग है।',
      meaningEnglish:
          'Meaning: And upon his family; indeed, You are Praiseworthy and Glorious.',
    ),
    DuroodSharifLineItem(
      lineNumber: 4,
      id: 'durood_p143_l4_barakah_salutation',
      partLabelHindi: 'हिस्सा 2 • पंक्ति 4',
      partLabelEnglish: 'Part 2 • Line 4',
      arabic: 'اَللّٰهُمَّ بَارِكْ عَلٰى مُحَمَّدٍ وَّعَلٰى اٰلِ',
      hindiReading: 'अल्लाहुम्मा बारिक अला मुहम्मदिन वअला आलि',
      englishReading: 'Allahumma barik \'ala Muhammadin wa \'ala ali',
      meaningHindi:
          'भावार्थ: ऐ अल्लाह! हमारे नबी और उनके परिवार पर बरकत नाज़िल फ़रमा।',
      meaningEnglish:
          'Meaning: O Allah, shower blessings upon our Prophet and his family.',
    ),
    DuroodSharifLineItem(
      lineNumber: 5,
      id: 'durood_p143_l5_barakah_like_ibrahim',
      partLabelHindi: 'हिस्सा 2 • पंक्ति 5',
      partLabelEnglish: 'Part 2 • Line 5',
      arabic: 'مُحَمَّدٍ كَمَا بَارَكْتَ عَلٰى اِبْرٰهِيْمَ',
      hindiReading: 'मुहम्मदिन कमा बारकता अला इब्राहीमा',
      englishReading: 'Muhammadin kama barakta \'ala Ibrahima',
      meaningHindi:
          'भावार्थ: जैसे तूने हज़रत इब्राहीम पर बरकत नाज़िल की।',
      meaningEnglish:
          'Meaning: Just as You showered blessings upon Ibrahim.',
    ),
    DuroodSharifLineItem(
      lineNumber: 6,
      id: 'durood_p143_l6_barakah_family_and_praise',
      partLabelHindi: 'हिस्सा 2 • पंक्ति 6',
      partLabelEnglish: 'Part 2 • Line 6',
      arabic: 'وَعَلٰى اٰلِ اِبْرٰهِيْمَ اِنَّكَ حَمِيْدٌ مَّجِيْدٌ ॰',
      hindiReading: 'वअला आलि इब्राहीमा इन्नका ह़मीदुम मजीद',
      englishReading: 'Wa \'ala ali Ibrahima innaka Hamidum-Majid',
      meaningHindi:
          'भावार्थ: और उनके परिवार पर भी; बेशक तू तारीफ़ वाला और बुज़ुर्ग है।',
      meaningEnglish:
          'Meaning: And upon his family; indeed, You are Praiseworthy and Glorious.',
    ),
  ];
}
