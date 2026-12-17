enum IzharCauseType {
  noonSakin,
  tanween,
}

class IzharExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String throatLetterArabic;
  final IzharCauseType causeType;

  const IzharExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.throatLetterArabic,
    required this.causeType,
  });
}

class IzharRow {
  final String id;
  final List<IzharExampleItem> items;

  const IzharRow({
    required this.id,
    required this.items,
  });
}

class IzharData {
  static const String lessonTitleHindi = 'इज़हार';
  static const String lessonTitleEnglish = 'Izhar';

  static const String ruleSummaryHindi =
      'नूने साकिन या तनवीन के बाद हुरूफ़े हल्क़ी (ء، ه، ع، ح، غ، خ) आएँ तो बिना गुन्ना के साफ़ पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When Noon Sakin or Tanween is followed by a throat letter (ء، ه، ع، ح، غ، خ), pronounce it clearly without ghunnah.';

  // स्क्रीनशॉट (1797530060422.jpeg / पेज 72) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 8 पंक्तियाँ
  static const List<IzharRow> rows = <IzharRow>[
    // Row 1 (RTL: right to left)
    IzharRow(
      id: 'row_1',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r1_narun_hamiyatun',
          arabic: 'نَارٌ حَامِيَةٌ',
          hindiReading: 'नारुन् हामियतुन्',
          englishReading: 'Narun Hamiyatun',
          throatLetterArabic: 'ح',
          causeType: IzharCauseType.tanween,
        ),
        IzharExampleItem(
          id: 'r1_tayran_ababilla',
          arabic: 'طَيْرًا اَبَابِيلَ',
          hindiReading: 'तैरन् अबाबीला',
          englishReading: 'Tayran Ababila',
          throatLetterArabic: 'ء',
          causeType: IzharCauseType.tanween,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    IzharRow(
      id: 'row_2',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r2_min_ghayrihi',
          arabic: 'مِنْ غَيْرِهِ',
          hindiReading: 'मिन् ग़ैरिह़ी',
          englishReading: 'Min Ghayrihi',
          throatLetterArabic: 'غ',
          causeType: IzharCauseType.noonSakin,
        ),
        IzharExampleItem(
          id: 'r2_liman_khashiya',
          arabic: 'لِمَنْ خَشِىَ',
          hindiReading: 'लिमन् ख़शिया',
          englishReading: 'Liman Khashiya',
          throatLetterArabic: 'خ',
          causeType: IzharCauseType.noonSakin,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    IzharRow(
      id: 'row_3',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r3_minhu_khitaban',
          arabic: 'مِنْهُ خِطَابًا',
          hindiReading: 'मिन्ह़ु ख़िताबन्',
          englishReading: 'Minhu Khitaban',
          throatLetterArabic: 'ه',
          causeType: IzharCauseType.noonSakin,
        ),
        IzharExampleItem(
          id: 'r3_yawmaidin_alayha',
          arabic: 'يَوْمَئِذٍ عَلَيْهَا',
          hindiReading: 'यौमइज़िन् अलैह़ा',
          englishReading: 'Yawma\'idhin \'Alayha',
          throatLetterArabic: 'ع',
          causeType: IzharCauseType.tanween,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    IzharRow(
      id: 'row_4',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r4_kufuwan_ahadun',
          arabic: 'كُفُوًا اَحَدٌ',
          hindiReading: 'कुफ़ुअन् अह़दुन्',
          englishReading: 'Kufuwan Ahadun',
          throatLetterArabic: 'ء',
          causeType: IzharCauseType.tanween,
        ),
        IzharExampleItem(
          id: 'r4_min_aynin_aniyatin',
          arabic: 'مِنْ عَيْنٍ اٰنِيَةٍ',
          hindiReading: 'मिन् ऐनिन् आनियतिन्',
          englishReading: 'Min \'Aynin Aniyatin',
          throatLetterArabic: 'ع',
          causeType: IzharCauseType.noonSakin,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    IzharRow(
      id: 'row_5',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r5_min_akhihi',
          arabic: 'مِنْ اَخِيهِ',
          hindiReading: 'मिन् अख़ीह़ि',
          englishReading: 'Min Akhihi',
          throatLetterArabic: 'ء',
          causeType: IzharCauseType.noonSakin,
        ),
        IzharExampleItem(
          id: 'r5_faman_ufiya',
          arabic: 'فَمَنْ عُفِىَ',
          hindiReading: 'फ़मन् उफ़िया',
          englishReading: 'Faman \'Ufiya',
          throatLetterArabic: 'ع',
          causeType: IzharCauseType.noonSakin,
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    IzharRow(
      id: 'row_6',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r6_kitabun_hakimun',
          arabic: 'كِتٰبٌ حَكِيمٌ',
          hindiReading: 'किताबुन् ह़कीमुन्',
          englishReading: 'Kitabun Hakimun',
          throatLetterArabic: 'ح',
          causeType: IzharCauseType.tanween,
        ),
        IzharExampleItem(
          id: 'r6_man_adhina',
          arabic: 'مَنْ اَذِنَ',
          hindiReading: 'मन् अज़िना',
          englishReading: 'Man Adhina',
          throatLetterArabic: 'ء',
          causeType: IzharCauseType.noonSakin,
        ),
      ],
    ),

    // Row 7 (RTL: right to left)
    IzharRow(
      id: 'row_7',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r7_adhabun_ghalidhun',
          arabic: 'عَذَابٌ غَلِيظٌ',
          hindiReading: 'अज़ाबुन् ग़लीज़ुन्',
          englishReading: '\'Adhabun Ghalidhun',
          throatLetterArabic: 'غ',
          causeType: IzharCauseType.tanween,
        ),
      ],
    ),

    // Row 8 (RTL: right to left)
    IzharRow(
      id: 'row_8',
      items: <IzharExampleItem>[
        IzharExampleItem(
          id: 'r8_hasidin_idha_hasada',
          arabic: 'حَاسِدٍ اِذَا حَسَدَ',
          hindiReading: 'हासिदिन् इज़ा ह़सदा',
          englishReading: 'Hasidin Idha Hasada',
          throatLetterArabic: 'ء',
          causeType: IzharCauseType.tanween,
        ),
      ],
    ),
  ];
}
