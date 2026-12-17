enum IkhfaCauseType {
  noonSakin,
  tanween,
}

class IkhfaExampleItem {
  final String id;
  final String arabic;
  final String hindiReading;
  final String englishReading;
  final String ikhfaLetterArabic;
  final IkhfaCauseType causeType;

  const IkhfaExampleItem({
    required this.id,
    required this.arabic,
    required this.hindiReading,
    required this.englishReading,
    required this.ikhfaLetterArabic,
    required this.causeType,
  });
}

class IkhfaRow {
  final String id;
  final List<IkhfaExampleItem> items;

  const IkhfaRow({
    required this.id,
    required this.items,
  });
}

class IkhfaData {
  static const String lessonTitleHindi = 'इख़फ़ा';
  static const String lessonTitleEnglish = 'Ikhfa';

  static const String ruleSummaryHindi =
      'नूने साकिन या तनवीन के बाद हुरूफ़े इख़फ़ा (ت، ث، ج، د، ذ، ز، س، ش، ص، ض، ط، ظ، ف، ق، ك) आएँ तो नाक में गुन्ना करते हुए छिपाकर पढ़ा जाता है।';

  static const String ruleSummaryEnglish =
      'When Noon Sakin or Tanween is followed by an Ikhfa letter, pronounce with nasal ghunnah in a hidden manner.';

  // स्क्रीनशॉट (1797530183994.jpeg / पेज 74) के अनुसार दाएँ से बाएँ (RTL) क्रम में सभी 7 पंक्तियाँ
  static const List<IkhfaRow> rows = <IkhfaRow>[
    // Row 1 (RTL: right to left)
    IkhfaRow(
      id: 'row_1',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r1_anta_mundhirun',
          arabic: 'اَنْتَ مُنْذِرٌ',
          hindiReading: 'अन्ता मुनज़िरुन्',
          englishReading: 'Anta Mundhirun',
          ikhfaLetterArabic: 'ت',
          causeType: IkhfaCauseType.noonSakin,
        ),
        IkhfaExampleItem(
          id: 'r1_kiraman_katibina',
          arabic: 'كِرَامًا كَاتِبِينَ',
          hindiReading: 'किरामन् कातिबीना',
          englishReading: 'Kiraman Katibina',
          ikhfaLetterArabic: 'ك',
          causeType: IkhfaCauseType.tanween,
        ),
      ],
    ),

    // Row 2 (RTL: right to left)
    IkhfaRow(
      id: 'row_2',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r2_kuntu_turaban',
          arabic: 'كُنْتُ تُرَابًا',
          hindiReading: 'कुन्तु तुराबन्',
          englishReading: 'Kuntu Turaban',
          ikhfaLetterArabic: 'ت',
          causeType: IkhfaCauseType.noonSakin,
        ),
        IkhfaExampleItem(
          id: 'r2_yatiman_faawa',
          arabic: 'يَتِيمًا فَاٰوٰى',
          hindiReading: 'यतीमन् फ़आवा',
          englishReading: 'Yatiman Fa\'awa',
          ikhfaLetterArabic: 'ف',
          causeType: IkhfaCauseType.tanween,
        ),
      ],
    ),

    // Row 3 (RTL: right to left)
    IkhfaRow(
      id: 'row_3',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r3_man_dakhalahu',
          arabic: 'مَنْ دَخَلَهُ',
          hindiReading: 'मन् दख़लह़ू',
          englishReading: 'Man Dakhalahu',
          ikhfaLetterArabic: 'د',
          causeType: IkhfaCauseType.noonSakin,
        ),
        IkhfaExampleItem(
          id: 'r3_untha_min_shayin',
          arabic: 'اُنْثٰى مِنْ شَىْءٍ',
          hindiReading: 'उन्सा मिन् शइइँ',
          englishReading: 'Untha Min Shay\'in',
          ikhfaLetterArabic: 'ث',
          causeType: IkhfaCauseType.noonSakin,
        ),
      ],
    ),

    // Row 4 (RTL: right to left)
    IkhfaRow(
      id: 'row_4',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r4_naran_dhata',
          arabic: 'نَارًا ذَاتَ',
          hindiReading: 'नारन् ज़ाता',
          englishReading: 'Naran Dhata',
          ikhfaLetterArabic: 'ذ',
          causeType: IkhfaCauseType.tanween,
        ),
        IkhfaExampleItem(
          id: 'r4_falan_tajida',
          arabic: 'فَلَنْ تَجِدَ',
          hindiReading: 'फ़लन् तजिदा',
          englishReading: 'Falan Tajida',
          ikhfaLetterArabic: 'ت',
          causeType: IkhfaCauseType.noonSakin,
        ),
      ],
    ),

    // Row 5 (RTL: right to left)
    IkhfaRow(
      id: 'row_5',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r5_yawma_yunfakhu',
          arabic: 'يَوْمَ يُنْفَخُ',
          hindiReading: 'यौम युनफ़ख़ु',
          englishReading: 'Yawma Yunfakhu',
          ikhfaLetterArabic: 'ف',
          causeType: IkhfaCauseType.noonSakin,
        ),
        IkhfaExampleItem(
          id: 'r5_man_tagha',
          arabic: 'مَنْ طَغٰى',
          hindiReading: 'मन् तग़ा',
          englishReading: 'Man Tagha',
          ikhfaLetterArabic: 'ط',
          causeType: IkhfaCauseType.noonSakin,
        ),
      ],
    ),

    // Row 6 (RTL: right to left)
    IkhfaRow(
      id: 'row_6',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r6_an_dayfin',
          arabic: 'عَنْ ضَيْفٍ',
          hindiReading: 'अन् ज़ैफ़िन्',
          englishReading: '\'An Dayfin',
          ikhfaLetterArabic: 'ض',
          causeType: IkhfaCauseType.noonSakin,
        ),
        IkhfaExampleItem(
          id: 'r6_man_thaqulat',
          arabic: 'مَنْ ثَقُلَتْ',
          hindiReading: 'मन् सक़ुलत',
          englishReading: 'Man Thaqulat',
          ikhfaLetterArabic: 'ث',
          causeType: IkhfaCauseType.noonSakin,
        ),
      ],
    ),

    // Row 7 (RTL: right to left)
    IkhfaRow(
      id: 'row_7',
      items: <IkhfaExampleItem>[
        IkhfaExampleItem(
          id: 'r7_anzalna',
          arabic: 'اَنْزَلْنَا',
          hindiReading: 'अनज़लना',
          englishReading: 'Anzalna',
          ikhfaLetterArabic: 'ز',
          causeType: IkhfaCauseType.noonSakin,
        ),
        IkhfaExampleItem(
          id: 'r7_yandhuruna',
          arabic: 'يَنْظُرُونَ',
          hindiReading: 'यनज़ुरूना',
          englishReading: 'Yandhuruna',
          ikhfaLetterArabic: 'ظ',
          causeType: IkhfaCauseType.noonSakin,
        ),
      ],
    ),
  ];
}
