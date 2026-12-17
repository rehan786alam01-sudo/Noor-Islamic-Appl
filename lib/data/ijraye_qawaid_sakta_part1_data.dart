class IjrayeQawaidSaktaPart1Item {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final bool hasSakta;
  final String noteHindi;
  final String noteEnglish;

  const IjrayeQawaidSaktaPart1Item({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.hasSakta,
    required this.noteHindi,
    required this.noteEnglish,
  });
}

class IjrayeQawaidSaktaPart1Data {
  static const String lessonTitleHindi = 'इजराये कवाएद (सकता व वक़्फ़ — भाग 1)';
  static const String lessonTitleEnglish = 'Ijraye Qawaid (Sakta & Waqf — Part 1)';
  static const String pageNumberLabel = '121';

  static const String saktaAlternateRuleHindi =
      'दोनो जगह बा ओर मीम को रा के साथ मिला कर पढ़ना भी दुरुस्त है। इस सूरत मे सकता ना होगा।';

  static const String saktaAlternateRuleEnglish =
      'In both places, joining Ba or Mim with Ra is also valid; in that case, Sakta will not be applied.';

  static const String mergedFormsCaption = '(بَرَّانَ - مَرَّاقٌ)';

  // स्क्रीनशॉट (1000197456.jpg / पेज 121) के अनुसार सभी 5 पंक्तियाँ
  static const List<IjrayeQawaidSaktaPart1Item> items =
      <IjrayeQawaidSaktaPart1Item>[
    IjrayeQawaidSaktaPart1Item(
      id: 's1_1_walyatamatta_u_fasawfa_ya_lamuna',
      arabic: 'وَلْيَتَمَتَّعُوا وقفہ فَسَوْفَ يَعْلَمُونَ',
      hindiReading: 'वल्यतमत्तऊ वक़्फ़ा फ़सौफ़ यअलमून',
      englishReading: 'Walyatamatta\'u Waqfah Fasawfa Ya\'lamun',
      hasSakta: false,
      noteHindi: 'निर्दिष्ट वक़्फ़ के स्थान पर ठहरकर आगे तिलावत जारी रखें।',
      noteEnglish: 'Observe the indicated pause/waqf and continue recitation.',
    ),
    IjrayeQawaidSaktaPart1Item(
      id: 's1_2_wa_lam_yaj_al_lahu_iwajan_sakta',
      arabic: 'وَلَمْ يَجْعَلْ لَّهُ عِوَجًا سکتہ ॰',
      hindiReading: 'वलम यजअल्लह़ू इबजन् सकता',
      englishReading: 'Wa Lam Yaj\'al-Lahu \'Iwajan Sakta',
      hasSakta: true,
      noteHindi: 'عِوَجًا पर बिना साँस तोड़े हल्का सकता (ठहराव) करके आगे पढ़ेंगे।',
      noteEnglish: 'Apply a brief Sakta (pause without breaking breath) on \'Iwajan.',
    ),
    IjrayeQawaidSaktaPart1Item(
      id: 's1_3_qayyiman_liyundhira_kalla_bal_sakta_rana',
      arabic: 'قَيِّمًا لِّيُنْذِرَ كَلَّا بَلْ سکتہ رَانَ ॰',
      hindiReading: 'क़य्यिमल् लियुनज़िरा कल्ला बल सकता रान',
      englishReading: 'Qayyimal-Liyundhira Kalla Bal Sakta Rana',
      hasSakta: true,
      noteHindi: 'بَلْ पर सकता करें या रा के साथ मिलाकर (بَرَّانَ) पढ़ेंगे तो सकता न होगा।',
      noteEnglish: 'Apply Sakta on Bal, or join with Ra (بَرَّانَ) without Sakta.',
    ),
    IjrayeQawaidSaktaPart1Item(
      id: 's1_4_wa_qila_man_sakta_raqin',
      arabic: 'وَقِيلَ مَنْ سکتہ رَاقٍ ॰',
      hindiReading: 'वक़ीला मन सकता राक़िन',
      englishReading: 'Wa Qila Man Sakta Raqin',
      hasSakta: true,
      noteHindi: 'مَنْ पर सकता करें या रा के साथ मिलाकर (مَرَّاقٌ) पढ़ेंगे तो सकता न होगा।',
      noteEnglish: 'Apply Sakta on Man, or join with Ra (مَرَّاقٌ) without Sakta.',
    ),
    IjrayeQawaidSaktaPart1Item(
      id: 's1_5_alastu_birabbikum_qalu_bala',
      arabic: 'اَلَسْتُ بِرَبِّكُمْ ۖ قَالُوا بَلٰى ۛ',
      hindiReading: 'अलस्तु बिरब्बिकुम क़ालू बला',
      englishReading: 'Alastu Birabbikum Qalu Bala',
      hasSakta: false,
      noteHindi: 'वक़्फ़ के चिह्नों (ۖ / ۛ) और मद् के नियमों का सही पालन करें।',
      noteEnglish: 'Observe waqf signs and prolongation rules accurately.',
    ),
  ];
}
